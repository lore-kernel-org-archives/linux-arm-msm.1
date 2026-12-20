Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786026;
	b=zXiCp/CgTwbFJuYOHn5wTxwSZlimIqND0PwEkXHm3Y7Sjzs9RYgt5Fm7dMfkttO/mTB8
	 YB1Djv87mUzPjULA6i+RSWS6RZN9dbn7FnQjj3k/s6w5Cg0GmjXpqEmSA3xFsPplPvcSF
	 DrMsO3LAwJX/Gel0jzrSM4tcJpBuA+mZroHZR5zoVbzATAeoFL6YqaQq0psfb04wQlfEQ
	 eKvjqkp7QNMdScKKSQ4mc1gRmhL5OIYJPsL4xSajtuLtJw+Z5f0WCkmfm1XfErao8pqzO
	 n9BF/p/lLju5jxpt+Jmp2JhAAz1egIvxklEPt0rtNHK5yela8TMvpnTm1uD7Nj+KIGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
	b=Qpy9zFwdUqdu+urj5xUPvv5WRc8cQM5iUfmfSLfhWTdvwD506UD6pCL9X4QgFy0wHGuZ
	 Frovh/fF1d0esqdkNtRIMZ0mwV/tdVsPc2ZBnHta4v1NqsDtOucL6p5EYEsPb10u9N0U4
	 qR6faa6ISWLMRzl/0M8AuSslOL9vaz1i6vUGqYob3BWPt2z77TUFGpHw+GDQzyUWNDGfT
	 Dglvlv/ZcJa034RmZj+J4N87h2xzP+yOPuilYM+s1IA/OyjTKgviNVHRSkNHlOs27I3Q8
	 Ct772NAq2K3nkMSVTQqCwZe8u1rOpEle65Vyr5/DF8ygD2Jn6VoBm2DGQShdEHABR/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfngRQwj;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0AB606A32F
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfngRQwj
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866668b9765so97575a34.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 09:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786025; x=1798390825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
        b=YfngRQwjAnsLf6KIuCjAZ11wpKTOBJkomUr35CdPTL2JjOl76AtBNlHc/gzLbra0GE
         hcvYXmFwPIqFRPF2NJngLIKnsq0eNePrCgwZgdTwYuy5/BCbA1X+Szjejec0P7/A3ks5
         XvUeHF+nWYeNfN/EcK2rqNvWjcMlkdC7Vk4MFoQmDFxmjLnwrFhqHklbBv4Aco7A0F/o
         AhrfZPcDtlmHb/9QQdpP7WfpILAEAt98nxxUBjWqXZTmd7Xei8wdxmUUuadH5ISpY4Ty
         z9CSyRwzSlfp6SE6E4a13QsB1lOLEDmMEd1bg67U5i8G8qlCVeXrqCgpT7SxNpfv20lK
         alXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786025; x=1798390825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
        b=qlPBWlix3BPr8fsVMWSbFZjrTuL4BlLNMfnyy6GWrLSc9DcnFFr7T4CyFUXVb3IJ2I
         KHlHCBxoE9ToGzyBLFtmNUzyzpzKk+JpshbVHsciJB4OjpgEFfSneWHr+bEeKw8uUYud
         eHHIeYK4VvlKRQJi4DgBvBf/9YGVwc8taGvTwGdqRf1MDAZfQfuPFb2Yw6Mtu5mB6x3e
         vA60+3P9y5NgxBYxJAIEDSRtEBaxsOx01vNmgaWHnk483uRTUb8kW4oQ5XrNXYWQUXQw
         ZJWht6+9q4htBQGi+Cn5h7QIa3uC7F4unt24EuvGnkl7L2oCEv9DT+gFVgVzO3VpKUej
         qjuQ==
X-Forwarded-Encrypted: i=1; AL+hErHRxR9Wx6sFFQ1OP+9IXUky+ozT/bVl1n7ZXfrmPNwax0806Az/bjBmfFk57QTFiNpOL7vANafg9172eGmn@vger.kernel.org
X-Gm-Message-State: AB4q+uHmyn/XE9ZSAl8B68Lt+P6drNNlnqm1kGumxm54BvqS1nEYugET
	oNXoWz9L/qN1XgtqlUbIKgKsv0MXxcPIHHvOrshTy3ZKwMGThPeoacTj
X-Gm-Gg: AZFdTZcU0XghWtOh4dMn+Jk2AuyFAalcs03aJ3au8w276mHWyXnBKiFfvQ2VQk3bdr+
	dKuy9ZzSlDWZ68qLBqURvs+CXsEJ+xWu374+4UN7wChawGGfihlgJMlcQoYrvo2Vvii+csCO+hd
	lqbqtvRcILXyYVtBMUPWJAGxUhawv+cOeTvauial4DpqELK3Z4m3Lturam9TdYxvihhTeTxJDJK
	oPWN0aXrM1UkCok9XPx5FKUgbSo4eHBZCOShp1KZulw9q3I0XmzSC3koc9fGkWtcVIpri5axhWV
	4BjWdjG60pNtSsZHkTYCeiEtzB2hH/tZLG21P4DJeSoVAWAj1NqIkzPu+JVs3vnl7J9RLp6nQhO
	MvGResy+V/EaizljQZeovs1pudgh0217wBKaf+9k8HDKr5zAKiiqaEhTutZU0YB2H8R7W1SG5vf
	Qsqk15jwDjwa6Jzhd61lTeoSl2q0RklieaOdpMeanJCp3eid8fqZDmp6bLmqYPHKGpIsskWhiFe
	TQOO6+cwFOUzikai6ALSmV6tCjQqD9Pzp3aJKnMGW/k48j52W+b+T5Zg5CxfeP22DtsLR9oMKmc
	X0FDcsHoj6xevnB3TYmlMFkgHn6JNiy3LDn32askTYTHW3xUJo4sm6b+kewpWrKD9r/xhUXNuGt
	ZZbff9LdD3i7RPztO3RSzZ/6KbX+zrTkK++zHHs0=
X-Received: by 2002:a05:6808:1b0a:b0:573:5cd9:3111 with SMTP id 5614622812f47-5856877a1d1mr3595878b6e.9.1797786024523;
        Sun, 20 Dec 2026 09:00:24 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-513118217e4sm3897402fac.5.2026.12.20.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:24 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Sun, 20 Dec 2026 17:00:19 +0000
Message-ID: <20261220170019.3834498-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

wsa883x_probe() enables the vdd regulator with regulator_enable() and
undoes it only at the err label. The regulator itself comes from
devm_regulator_get(), which only puts it, and the driver has no remove
callback, so nothing else disables it.

Two error paths return directly instead of going through err: the
failure of devm_add_action_or_reset() for the reset action, and the
failure of devm_hwmon_device_register_with_info(). On either one, probe
fails with vdd still enabled and its enable count unbalanced, so the
supply can never be switched off again, and a later successful probe
adds another enable on top.

Jump to err on both paths, as the regmap and runtime PM failures
already do.

This was found with an experimental script that looks for error returns
in the middle of a function that skip the cleanup label used by earlier
failures. We wrote it for a research project that turns review feedback
on earlier kernel patches into search rules. The hit was then checked by
an AI code review agent, and I confirmed it by reading the code.

I have no WSA883x hardware, so the probe was run in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, on a SoundWire bus and a vdd regulator
registered by a test module, with allocation failures injected into the
probe one at a time (fail-nth). When the failure is in
devm_add_action_or_reset() or in devm_hwmon_device_register_with_info(),
probe fails, the use count of vdd stays raised, and the regulator core
warns when devres puts the supply:

  WARNING: drivers/regulator/core.c:2678 at _regulator_put+0x70/0x80

With this patch no probe that returns an error from wsa883x_probe()
leaves vdd enabled. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: cf6518224776 ("ASoC: codecs: wsa883x: Handle shared reset GPIO for WSA883x speakers")
Fixes: a02c42d41af7 ("ASoC: codecs: wsa883x: Implement temperature reading and hwmon")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 sound/soc/codecs/wsa883x.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..deb0acc7aa27 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -1644,7 +1644,7 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	wsa883x_reset_deassert(wsa883x);
 	ret = devm_add_action_or_reset(dev, wsa883x_reset_assert, wsa883x);
 	if (ret)
-		return ret;
+		goto err;
 
 	wsa883x->regmap = devm_regmap_init_sdw(pdev, &wsa883x_regmap_config);
 	if (IS_ERR(wsa883x->regmap)) {
@@ -1660,9 +1660,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 							     wsa883x,
 							     &wsa883x_hwmon_chip_info,
 							     NULL);
-		if (IS_ERR(hwmon))
-			return dev_err_probe(dev, PTR_ERR(hwmon),
-					     "Failed to register hwmon sensor\n");
+		if (IS_ERR(hwmon)) {
+			ret = dev_err_probe(dev, PTR_ERR(hwmon),
+					    "Failed to register hwmon sensor\n");
+			goto err;
+		}
 	}
 
 	pm_runtime_set_autosuspend_delay(dev, 3000);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

