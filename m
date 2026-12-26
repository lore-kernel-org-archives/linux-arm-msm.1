Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290549;
	b=J/4Og2HrAJ6zHlkFyH0i/NKjYlJLK1D5q0RH5W1K6gRdi0WTg4cxv27y++zlyE3jogOh
	 IQHRPj5IT+Xb7juiCRdlYGwRl0BY3MrhbwBTTQsv+oWUfbIwoKzKu2SUuV17xWqlJHIul
	 nFIlBmNTrbWM89GDp07qEQSRQ+BMa1MaXCD5B3THzHIY9/t/BxNv+1vV8YjtczDHiS8Z3
	 HcOvaPlfw0hX68qrHKRUSKl06g1C/iLj8TOzCPCaSbX02+7EMvzSTYhXZIbSEI5K1afTQ
	 IqmubFuC7i5hYHZtC2029l1GekbxKovEUAb2UXOmRwj6Q1jZ7o+U7tzBD7QODV0bWGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rnpxot/xLsnfj4ApX31fuJVm8nD7QAKZmWPkUFoujhY=;
	b=CDqFo4pEXES+mASfnO5i8nJ0a93vTbzuzjDufq2In7sws/Lb2Q6r1JMjs6499YoAK4LF
	 NMXvdTR3jRbNLu+QPpIkegppFTvIZEPDkQM6/QsBWN9Wib0bCN1LTD+KhYxbOkK51R3Gp
	 42MWUVxySmSrbFjl8+yC+hgyUs5clfUXRTx8lJMVAWP1d3C0khIB/IFIOWQsHqzzHqN8h
	 k9FnZfc+jbAD9GAxPXIlyXq2gC3q5bpT+hcV8U7H3lGn8V9Xy9NL6qw4zbDdH5egBdG4M
	 elNWy1l7LuJukDyq/Vv5lKSkLRpVGyyRKFcH0Kea3QlTI0oN783takyxR7+UCdVGm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XzUmbAvx;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E60606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XzUmbAvx
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95284f2cf2aso406027785a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 05:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290548; x=1798895348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rnpxot/xLsnfj4ApX31fuJVm8nD7QAKZmWPkUFoujhY=;
        b=XzUmbAvxyDJhTv/X/9xMxBRsMu98wbWcPdv5Eu2siHBqpcFqA/8wvWjXlybVHojq5u
         dOVIb+E2QCDuvln0vAHadAJwKPp7TzaOOv1d2zcV/xgCnxMb2DDt1Ij8reokUqu5hytY
         sbo9yvxnCd1OHDhKKhjM0GP3kLQ3OS2Vow/5TwwjnbO8GdrMnCoDjgpBH6OpYrOtjEK9
         pyv2KMFDeU0t1NlIfmD4xIyN1BTmZlim/k9zadfTl+qJLtdRcAXgh+ZuQ1c4FloUTzQr
         d31mJpxkGqg17tfhT1PAZQZXpzqAhI2+mn3OR+1RW5S0Zfw1s1ciSPPCAVWdnEVMTRMF
         Yr+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290548; x=1798895348;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rnpxot/xLsnfj4ApX31fuJVm8nD7QAKZmWPkUFoujhY=;
        b=PpGlanwVDMYY+2Q93gj7SPNKJIDAAHIsdPvV+WBlNBDtSTMf/kYjpYHIieiMpd7Xvl
         3A6vS3HGE4209T/Gq7Lfzeow6yfgPX/1SNmX41e6NQ7jvZt7hNXpfxJHijSUk+uHekVW
         sMsUZerChgNUhaM2nRdrbz8qMyQi9F2E0PftKjYX0OJxBYieYQqrrdEtQ31Ky9NaMVh8
         ZHmy98ko7IH+MrdCBw50lkYbKDtlKXEbjlLZEysobR936S+0btD0QuU8UxzR9lDR+6pL
         9ERsWG377Mxnqyt3cTnvrqNfPSg4bE6yXuxGljCOeoqttwbBuRDoA4jNv3ezxWsBfWYF
         s39A==
X-Forwarded-Encrypted: i=1; AL+hErExcM2GY/P4u8Fbr+W+zjW90vKOBX8Exjw1z7IargYKHuVFsD/hSINflg9NmhGf43n530fP8TqWegyPUovq@vger.kernel.org
X-Gm-Message-State: AB4q+uGmTUQLurNrrgpNLGnI8hVydtMJifL3E9oZQKU7DlKiYdy65PQk
	kF6vZjlqzyfHLfSnTALrvjBnjv72zxGB3P6rSnL6gK2SYZ7LgHMg2Wjm84Sg7LKxbzU=
X-Gm-Gg: AZFdTZcxEiBh7kInehPufYagFpFfaxlu9Kv1vncFJAJdS9K+CUQ0+87gDyuRMrmuCDM
	IGqcXGf9WSiXTA6uZP9byvERJQLyzF958RX2BsZuJurwYz5Ao4mIb068DkIes0lR0wVmBHycNPz
	c+FJ2c/DN4g0Zd+c1TsgwSNJC6ocI620trqhSbG/nho2XQl+KUuoE9c7cOQR3zr0BYyHX4B5GdV
	ARTb0JJuCvtGslYJTl0cTgKxI3hdAirae4CqHnQm6EQQ/E4MOP4sQpM4RYGjc2u7wtugX7N6Btq
	GnB39mzM2dUEsoCLeJPlzTWSbcIi2spbNJGtJWNzMa+q8W6aNxkLeQuJbv0c61JJmmy1O3zWEFW
	nx0wyNioYklZvI4BfDviCwia6V9zzvsM3Ky3ojVQkyfO+RlxjW8SsBMNLq0X4MBWDkx2PaXuhnO
	KfvBbayi4sELIMdzDb3NvU6mJcsU62fBey0jTjijG1wXsFKyFquEZP8MgC6H0cU4DnoHiPN969i
	UcdVMwiWhbwSsiJn5QVo8E1r5d9Gty6WgeCQqQEpKLWgguntN0u1Z6YHE+Ruk4V8pJjwA5mSp4G
	F8844Sdnt8+JTrjOSyp/J3OC5C8=
X-Received: by 2002:a05:620a:448f:b0:94b:934f:9b69 with SMTP id af79cd13be357-9562ce99dc2mr2507353185a.63.1798290548345;
        Sat, 26 Dec 2026 05:09:08 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm1311434485a.0.2026.12.26.05.09.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:09:08 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Jesse Casco <jesse.casco@gmail.com>,
	Maulik Shah <maulik.shah@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] regulator: qcom-rpmh: read initial enable state during probe
Date: Sat, 26 Dec 2026 08:09:01 -0500
Message-ID: <20261226130901.26104-1-lnicoara@thinkoid.org>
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

rpmh_regulator_init_vreg() initializes vreg->enabled to -EINVAL, and
rpmh_regulator_determine_initial_mode() reads RPMH_REGULATOR_REG_ENABLE
via rpmh_read() solely to gate mode readback while discarding the enable
bit (and is skipped altogether when regulator-initial-mode is set in
DT). Because rpmh_regulator_is_enabled() continues returning -EINVAL for
every regulator never enabled by a Linux consumer,
regulator_late_cleanup() skips disabling bootloader-enabled rails with
zero active consumers.

Move the REGULATOR_MODE_INVALID guard inside
rpmh_regulator_determine_initial_mode() after reading the ENABLE
register, record the readback enable bit in vreg->enabled when still
-EINVAL, and track deferred probe-time voltage votes via voltage_pending
so an initially disabled regulator still programs its cached voltage
before its first enable.

Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>

---
Sending as RFC because enabling is_enabled() readback activates
regulator_late_cleanup() at t=30s across all Qualcomm RPMh platforms:

On Dell XPS 13 9345 (X1E-80-100), rpmh_read() at boot showed 11 rails
with state=unknown and zero active consumers: 6 were already disabled in
VRM hardware, and 5 were left enabled in HPM by UEFI (vreg_l8b_3p0,
vreg_l2i_1p2, vreg_l1c_1p2, vreg_l2c_0p8, and vreg_l1i_1p8). With this
patch (tested on v7.4-rc5 and rebased onto next/master after
d979b7807189), regulator_late_cleanup() cleanly disabled the
UEFI-enabled rails with zero state=unknown regulators remaining, and
combined with touchscreen power-down cut overnight lid-closed deep-sleep
drain from 0.60 W to 0.435 W (~0.37 W net).

The open question for broader Qualcomm boards is whether existing DTs
silently rely on bootloader-enabled unconsumed rails (for example,
vreg_l1i_1p8 has zero Linux consumers across current X1E80100 board DTs,
and boards without camera/display consumers wired may rely on similar
rails). On XPS 13 9345, disabling all five rails live kept USB hosts and
USB-C PD online (SuperSpeed/DP hot-plug after t=30s is still being
checked). Should DTs mark any truly required unconsumed rails
regulator-always-on before enabling this globally, or is there a safer
opt-in path?

base-commit: 742bc5bf1c12 (next/master)

diff --git a/drivers/regulator/qcom-rpmh-regulator.c b/drivers/regulator/qcom-rpmh-regulator.c
--- a/drivers/regulator/qcom-rpmh-regulator.c
+++ b/drivers/regulator/qcom-rpmh-regulator.c
@@ -164,6 +164,8 @@
  *				only used by BOB rpmh-regulator resources.
  * @voltage_selector:		Selector used for get_voltage_sel() and
  *				set_voltage_sel() callbacks
+ * @voltage_pending:		Boolean flag indicating that voltage_selector
+ *				was cached during probe and not yet written
  * @mode:			RPMh VRM regulator current framework mode
  */
 struct rpmh_vreg {
@@ -176,6 +178,7 @@
 	int				enabled;
 	bool				bypassed;
 	int				voltage_selector;
+	bool				voltage_pending;
 	unsigned int			mode;
 };
 
@@ -235,8 +238,10 @@
 							selector), 1000);
 
 	ret = rpmh_regulator_send_request(vreg, &cmd, wait_for_ack);
-	if (!ret)
+	if (!ret) {
 		vreg->voltage_selector = selector;
+		vreg->voltage_pending = false;
+	}
 
 	return ret;
 }
@@ -252,6 +257,7 @@
 		 * enabled or disabled.
 		 */
 		vreg->voltage_selector = selector;
+		vreg->voltage_pending = true;
 		return 0;
 	}
 
@@ -308,7 +314,8 @@
 	};
 	int ret;
 
-	if (vreg->enabled == -EINVAL &&
+	if ((vreg->enabled == -EINVAL ||
+	     (enable && vreg->voltage_pending)) &&
 	    vreg->voltage_selector != -ENOTRECOVERABLE) {
 		ret = _rpmh_regulator_vrm_set_voltage_sel(rdev,
 						vreg->voltage_selector, true);
@@ -634,9 +641,16 @@
 	}
 
 	sts = cmd.data & RPMH_REGULATOR_ENABLE_MASK;
+	if (vreg->enabled == -EINVAL)
+		vreg->enabled = sts;
+
 	if (!sts)
 		return 0;
 
+	/* Keep a mode already applied by set_machine_constraints() */
+	if (vreg->mode != REGULATOR_MODE_INVALID)
+		return 0;
+
 	if (vreg->hw_data->regulator_type == XOB)
 		return 0;
 
@@ -2033,10 +2047,6 @@
 		if (ret < 0)
 			return ret;
 
-		/* Keep a mode already applied by set_machine_constraints() */
-		if (vreg->mode != REGULATOR_MODE_INVALID)
-			continue;
-
 		ret = rpmh_regulator_determine_initial_mode(vreg);
 		if (ret < 0)
 			dev_err(dev, "failed to read initial mode for %s\n",
-- 
2.56.1
