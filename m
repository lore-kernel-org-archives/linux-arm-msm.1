Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214823;
	b=z6R3U7Ol34nXevPKu4KK0IUoyVNa6oybr6JLZYOEPo0Yj+wV2pSlJcFOFm8V0+Nrvx8b
	 J/d4cd45v3Qmliy1jRJz7vvsgl9gpZ1pY/Ye/X4Hnib/qxJCxL7KxqV4rlBbG8Sa4N6mh
	 Nn8D4fMX5zPilVFP7HXwKNibC2e/tryNGLsonuzvl9D402ZR7/qLV9gPXNpkrA+bSIwya
	 KVKnxVBYAwlwHlpdVgB+ST4Eydb4VkW0pE2quGOItVAy6ZogFSxR7JjS4GZ1xJD5IUeu5
	 7noEqqLPj7KjYbZpSDELpRd276QPG0kV6wqWSCi4rmlcRwtWwCAFeGeJBp20iNBYEsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SZeC6Hw9FQHchXMFXDyfhMztEtnWCD0NaU8xuKa+9O4=;
	b=rzFXAv8/dAsSGRzd1sn3kYDtJJ1OBt3le02YSL+D40xhFq0s6LZLcKIIpgTAEIgpzDr6
	 ELwcbCv3MtKHuKHYnhaCaxr+pxpvqK+Q47Jyjzl4Z6iKVfEu3f87vRcSCrHrMzGHz8acO
	 J11GtsT6t1Ge92FNKjT73i6HGBmcs4k+cypdOD7Cp/n8zDU3rcFIB1cKM7L//uWNc8yrf
	 dkx+hyxqUbGtW/7WV7E8FbTP2asffAnxZ8tUxtJST4ko+JeFuKf5sk6s7vp/fUqmdgoUz
	 f0nyBPyCFNChgNI9Yx1zdr83HGbLQuZg1bG31TUlI0rr8jg9EwuU+tLxYrI2/uhGbZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KauOGzMA;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471B7606A327
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 471B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KauOGzMA
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67df3b1ca06so14547606d50.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214822; x=1796819622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SZeC6Hw9FQHchXMFXDyfhMztEtnWCD0NaU8xuKa+9O4=;
        b=KauOGzMAm+1dBTLVkKETBIrdxualloW4CkPeq6ADbrt0mVYDsmUOUI/+EZSJwAfXs1
         6pUaECFfu35WipptNa3sv9ajdZ9US8m5gJHDjL15CVJlAdUxp6sjSxQvvsvayMuHiIA7
         E41ZGyCnUBXmGe+tc41U1F8OP17uLYZ4cTVfFDyaM4OE0qMFdZ+z3wQGbz39AgPBIlIR
         8hyDWy3GtLDHzfHRvTfTGpqYh90SY8zAc5PQ31ws46+T+H1CvrlGZjSqwzRBKXLipbnn
         BE56Yu1XskZKfjwyBau04GcWS95+MGFZcfUwKOOJzawYbVWnTLNpi6WgdBk7F2Zn/lod
         Raww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214822; x=1796819622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZeC6Hw9FQHchXMFXDyfhMztEtnWCD0NaU8xuKa+9O4=;
        b=h5pds7hyYY4uqGCN6cRLpwyL9mUmlyN+SZQbPEGvwgjw8qCZL/f8fwzDdfej/h3nAF
         9Y3bhrn6a9yEbPDXoF6YuibIx+NSY81T9HHCJh6VdqxCkN+BHZRnLJCVSO62xVUAxB/H
         rgy7R13ln+MQb11D7ixzg2wr+0LAh4oCFjOCt/igHIbrCpsR3hoWjH710jV5z7z6YqIZ
         rwMPE5I+qWoK+Cb1q22oPcdLAL119c0v7LlhGayS8fpjFyrEgJbG0IXofbJGjQFdlQi9
         rzJceF1cQ6F2UB24K1KRgTyaNzj72ZAVYhkroUnNzVuGE5aJGCQtNpCoMqQiDK7I9tY9
         AJwQ==
X-Gm-Message-State: APuU4Z/6BNfvXH2UeZiUs43AKO4cxz6JwVXdKszg1IT5jsU+KAq2Ux0u
	MGcfgc5vwxNYTfSMsIgzBXKG0HU2Eb/OABZbLB3DuZssN1PsKxVkvkQu
X-Gm-Gg: AZFdTZf98gmBaSrESUvWAXEyt5/vnnVYg/SztuvSyIglgU0y7XPyy4RSDL3FSgjOG9i
	RNk+5YRRreV7EjYtEjMPoZ3MKgfLeNoUn874iMpNq6ofj4PtPlvSi9BjIF49sU4t5jPfn8EM6tt
	Ka59/3mthrM21X5oGpHUl/Krj1RGydgXt5GYXVkPY8pruIW5Hr/7e3BwczfxjHRFmwSdx26IJKl
	U5guW0qso1OCq5oKt32Ks6kRHIseqaITNeKEAGnwCCYwpZjzbo/xaY+WldNDBTyKm2Wy6yVXujd
	JfTghVNwknHczH9lmm2x/UDg7ZEBhxpJ2tY8LtS/TZstNQR9v/DZIOy8gG29HyA2DNVXGOPdgSX
	oLXYtbqkUI8CgtuKNe/6zKDipS2n/TL80YURnckLRqK50S7udWOAs+StEFQWmyGwuv8Dj5k77Wd
	MPiPZvBINtc7VRslidGo+9TpCK2We0yAQfJOhsOPtASmLy/Y401w+rbS+RV39cfRTyWVALvlAY9
	xumgTQ1yWvhXUeLzWOB9WRyGFChShLNmfNhTJzWqxECtBx1QbfWThSTrFE83Wfw4eMlBBhg5/DM
	Bdb9zuFtu1O7sADQHj5FgROGok6ntcy6IVdXR6umSA==
X-Received: by 2002:a05:690c:6381:b0:8ad:bc2e:aad1 with SMTP id 00721157ae682-8b52042e7b9mr179185407b3.17.1796214822079;
        Wed, 02 Dec 2026 04:33:42 -0800 (PST)
Received: from WillzDenali.lan ([2600:1702:7a80:3c5e::c81])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm158763707b3.12.2026.12.02.04.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:33:41 -0800 (PST)
From: Brandon Williams <turbine.bmw@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Brandon Williams <turbine.bmw@gmail.com>,
	Val Packett <val@packett.cool>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v2] power: supply: qcom_battmgr: treat a start threshold of 0 as none
Date: Wed,  2 Dec 2026 07:29:52 -0500
Message-ID: <20261202122952.592981-1-turbine.bmw@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

UPower turns a charge limit off by writing 0 to
charge_control_start_threshold and 100 to charge_control_end_threshold.
Since commit 8809980fdc8a ("power: supply: qcom_battmgr: clamp charge
control thresholds") the driver raises the 0 to
CHARGE_CTRL_START_THR_MIN, so the firmware is told to charge to 100%
but resume only below 50%. A battery that the limit had stopped at its
end threshold, say 80%, then stays at "Not charging" until it drains
below 50%, and turning the limit off appears to do nothing.

Disabling charge control through the request's enable bit was tried
and reverted, as the firmware did not behave as expected with it.
Instead, take a start threshold of 0 to mean that there is none: keep
the end threshold and use the smallest step, CHARGE_CTRL_DELTA_SOC, so
that charging resumes as soon as the level drops below it. The start
sent to the firmware stays within [50, 95], as the end threshold is at
least 55. The start is remembered as 0, so a following end threshold
write keeps the small step, whichever order userspace writes them in.

Tested on a Microsoft Surface Pro 11 (X1E80100) with UPower 1.91.5: with
the battery held at 80% on a 75-80 window, turning the limit off set
95-100 and the battery charged at once; turning it back on restored
75-80.

Link: https://gitlab.freedesktop.org/upower/upower/-/issues/327
Fixes: 8809980fdc8a ("power: supply: qcom_battmgr: clamp charge control thresholds")
Cc: Val Packett <val@packett.cool>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Brandon Williams <turbine.bmw@gmail.com>
---
Changes in v2:
- Drop the deprecated Assisted-by tag (Konrad)
- Test start_soc == 0 instead of start_soc <= 0 to match the 0-100 ABI
  range, and drop the redundant start_soc = 0 assignment (Konrad)
- Drop the added inline comment (Konrad)
- Link to v1: https://lore.kernel.org/all/20261128012449.323479-1-turbine.bmw@gmail.com/

Based on sre/linux-power-supply for-next. Hardware-tested as a backport
to 7.3.6 (the same logic laid out with a goto, on top of a local change
that returns the request status like ffce9bb777f2); a userspace harness
running both versions' setters over 100000+ random non-negative
threshold writes gave identical firmware requests and sysfs values.
Compile-tested with W=1.

This keeps the 50% floor Fenglin explained in the thread on Val's series
and does not use the enable bit, whose removal is 8e8856396b54.

 drivers/power/supply/qcom_battmgr.c | 34 +++++++++++++++++------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 0789303..3277743 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -762,21 +762,27 @@ static int qcom_battmgr_set_charge_start_threshold(struct qcom_battmgr *battmgr,
 	u32 target_soc, delta_soc;
 	int ret;
 
-	start_soc = clamp(start_soc, CHARGE_CTRL_START_THR_MIN, CHARGE_CTRL_START_THR_MAX);
-
-	/*
-	 * If the new start threshold is larger than the old end threshold,
-	 * move the end threshold one step (DELTA_SOC) after the new start
-	 * threshold.
-	 */
-	if (start_soc > battmgr->info.charge_ctrl_end) {
-		target_soc = start_soc + CHARGE_CTRL_DELTA_SOC;
-		target_soc = min_t(u32, target_soc, CHARGE_CTRL_END_THR_MAX);
-		delta_soc = target_soc - start_soc;
-		delta_soc = min_t(u32, delta_soc, CHARGE_CTRL_DELTA_SOC);
+	if (start_soc == 0) {
+		target_soc = battmgr->info.charge_ctrl_end ?: CHARGE_CTRL_END_THR_MAX;
+		delta_soc = CHARGE_CTRL_DELTA_SOC;
 	} else {
-		target_soc =  battmgr->info.charge_ctrl_end;
-		delta_soc = battmgr->info.charge_ctrl_end - start_soc;
+		start_soc = clamp(start_soc, CHARGE_CTRL_START_THR_MIN,
+				  CHARGE_CTRL_START_THR_MAX);
+
+		/*
+		 * If the new start threshold is larger than the old end
+		 * threshold, move the end threshold one step (DELTA_SOC)
+		 * after the new start threshold.
+		 */
+		if (start_soc > battmgr->info.charge_ctrl_end) {
+			target_soc = start_soc + CHARGE_CTRL_DELTA_SOC;
+			target_soc = min_t(u32, target_soc, CHARGE_CTRL_END_THR_MAX);
+			delta_soc = target_soc - start_soc;
+			delta_soc = min_t(u32, delta_soc, CHARGE_CTRL_DELTA_SOC);
+		} else {
+			target_soc = battmgr->info.charge_ctrl_end;
+			delta_soc = battmgr->info.charge_ctrl_end - start_soc;
+		}
 	}
 
 	mutex_lock(&battmgr->lock);
base-commit: 4f9bf356cbfb8aa6e73b1d05e182445723a4bb49
-- 
2.56.1

