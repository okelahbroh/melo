/*
 * Copyright (C) 2026 Melo Project
 *
 * Licensed under the GNU General Public License, version 3 or later.
 * You may obtain a copy of the License at
 *
 *      https://www.gnu.org/licenses/gpl-3.0.html
 */
package `in`.melo.utils

import android.app.ActivityManager
import android.content.Context
import android.os.Build

/** A rough read of how much a phone can draw per frame, used only to pick first-run defaults. */
object DeviceTier {
    private const val LOW_END_RAM_BYTES = 4_600_000_000L

    /**
     * True for phones that struggle with blur effects: Android's low-RAM flag, about 4 GB of RAM
     * or less, or an entry-level Unisoc chip (the Realme C35's T616, for one).
     */
    fun isLowEnd(context: Context): Boolean = runCatching {
        val manager = context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        val memory = ActivityManager.MemoryInfo().also(manager::getMemoryInfo)
        val soc = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) Build.SOC_MANUFACTURER else ""
        val hardware = Build.HARDWARE.lowercase()
        manager.isLowRamDevice ||
            memory.totalMem in 1 until LOW_END_RAM_BYTES ||
            soc.equals("UNISOC", ignoreCase = true) || soc.equals("Spreadtrum", ignoreCase = true) ||
            hardware.startsWith("ums") || hardware.startsWith("sp9") || hardware.startsWith("sc9")
    }.getOrDefault(false)
}
