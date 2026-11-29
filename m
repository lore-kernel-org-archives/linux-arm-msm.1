Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980478;
	b=NLi42EI1lQt/oA/CEzSmuzso5nMcDbitX3lsgBSOd2eGsmWb5wVhnV+vG1lr4M1cMUiV
	 e6k6RV2GNQJe6kiApRde5nppH3kjQ+1d1LNRTr4g0s+QLpra9dcM6+/0wfDHCa5ODeBKl
	 VSgmit6HtYAvQjW3SVARGdeTPupXUHkktZ2FxFerL/qvx7HwpUgg7yVPXB+ZFnxj0Db31
	 0d2a+DC7w3ilC80RG/6PcXTzuVpASxFK7loNCGni+IqXqtUwbGbgEUcgrcaaC2/36P16L
	 xRepvYOBWG/57hJxpbPv9jabWEQ70NYHPO7n/FavTeghAEvdDXzs3wdLKi5Jf5gRMBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XPjP8OMZKfNE5twsZ6beKdhu74YMTDeujr3Cedb74q4=;
	b=FpyPDCx01KVR6Lqg9OyBaztCbmE+q7WolNlVq0vYtgR4Lli+nrcWZm0HqYinbUlZEm2D
	 lHm+mw82y+q8HYGJ8eT3oB4jryJ5N+PpWHrmvkyn/M1r14aX4hEWZsWByUUCl7x6FflW5
	 TXGhF7DThkhEgJSwSGnr1tl621CiZFntycRlNuviLw1J7cuJLp0ZSr00ZwIRJevXNjcNw
	 WT5Rqm4ruPBxW3o9hf7qKijzEDHeM4qRdMPTr4oXD2485ARqSmDb9Mhq4XrHevO+jTMFT
	 FNnb1/oQ4huyVZy/SgxfilaHKOF1DgXzSCPBOP0aInoIsPcJSoOUaax5tkuOJdECnAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyfy02eJ;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8D1606A323
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 19:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8D1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyfy02eJ
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4211908e87.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 11:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980476; x=1796585276; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPjP8OMZKfNE5twsZ6beKdhu74YMTDeujr3Cedb74q4=;
        b=uyfy02eJVzdgXBWT0kF4qaPTTrQPF2gKcUJssAGGrRZ3nVept0k56a6ni5+GkvExs+
         bGfIiA//atfu8gFR15dAGkARxKSzaRu99pl2WDDyVJxJnz7CRyk8uwRNvlt0v4zte3Kb
         YHOz1d3sZVlKoJ1yUDUkLPMFCyB0xSMVzrcGyeLE566vL9mD5mVoEoB/0uOtrVav6FR9
         2VSI9T29YFjTa/CueuJETby9xmUnoFkbEP/OsCxifrBvhPTEQRttlTvDd+8Dsf3DDtc4
         62xihY2XPoGT+II/pgu+VMyDhKg9qCa/GrwzmGT5U7pf0rM9OIpuqlbq1BF3GwEdtmf9
         6pxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980476; x=1796585276;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XPjP8OMZKfNE5twsZ6beKdhu74YMTDeujr3Cedb74q4=;
        b=jUcGAeHawhyVRzX0f2VE6G7xhZxPFyoGOtszpxUrcnRoCWbGPLn8xkK6mlXogstQhd
         +5yVKIr8X0jnD9evj4gdHEgZxQ2Ktk/dvA64VzChdWaQZNWTl7Ltabb+xHuk4m3n47qc
         ag+0QnJl4AMrZ33UjXz/iqiruAFRwb7doYyxHSIB9bhxQnI0t61dhkN2TtCYEiQMxHSh
         AUX8DgItFKGn79WJnL/z85Y7mXJvGmPwSgKY9gAcgEaY8gMtWjPxWXf/vAvUrbDuGv6l
         HSwnG7df8GtvLdCdRTsQwEs0iPdi3GD5ki3D7IBcASDgbrrxezADeupusHliryocmH+l
         K7XQ==
X-Forwarded-Encrypted: i=1; AL+hErFzZz4M20sqIGs3kMq7zcfnGrTjHQjEKxMoffkr3bAvOqLFZjiFwauCYETt0wP31HOAbxG6yoEHoQqZcO24@vger.kernel.org
X-Gm-Message-State: APuU4Z9FijsS5kmMKTzQtnIiC6umRN8qzb2nog2a8GzeFG9GFyPO4nhT
	ZhmsITeg5eBBomW8Dgmtfh8UHo8eeLDB9n6Xb+LuOKmbytZh4hfmFnbr
X-Gm-Gg: AZFdTZf/OxESLqxJOsuBM5umQhFHPyvD1gi0CNEgSMliR7OKwk6w7o8898EQGkYVXfX
	RRTeWsqTNPuOJBR9PiH9dSpWI82xeeuGSX0SF5p1zzUKQFm/18jeMrTGaU5+wMDKSrGtzjCHkZt
	X0NBBBFMuLJ3HuWMFpDNKu4mR8ZMOxc/Q00lxoQk2RsYqcZutbpC17rxpwUGa5d1drk9vCFPvQ6
	qSQZpxVEvxHgVkrIXn1J2FzuCYt0FGBUhrZC56VYFS3Xh+F2wl/kOyFte+Bj90v+q4CCequjB0F
	XV//7aT4kX8GO3qAtsv+iqlsU3b+FpR60tSpZHPlY9dmetqwYBFsWpsT4hfGasoJtMSqbdTcdJ8
	GGaobSXl+DcDBw9Mm+3lwdHG/RKEa6sfxONT3CvGQGQq08p0AewhVb48W9t7A7OyHVrC4v+rZHC
	rb8zyFDhRs17iHjILFAKu5rfCNOCC3+V0k4jRf3i5uwVDoKz6GNd5QIyu92LS0mqRe0aJRXnxBq
	LpxJRk27hJkz13eZVXjrgU01Jl5d+54W9Hg8YYThtYS+lVAwBYEb4vBfnxdd5jhC9ROpU7FVHK7
	Oe6Yo/CrgUYqugohUO3f043k53iYMVg=
X-Received: by 2002:a05:6512:3503:b0:5c1:4a42:fb07 with SMTP id 2adb3069b0e04-5c1bc84b95fmr8924969e87.64.1795980475856;
        Sun, 29 Nov 2026 11:27:55 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:27:55 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
Subject: 
 [PATCH] soundwire: qcom: handle interface clock failure on runtime resume
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033513.2.3324784559138164822.pattern-ext-053.3@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

After runtime suspend releases the interface clock, PCM startup can
request a runtime resume. On SDM845 with WCD9340, an RPMh active vote
for the parent clock can time out during clk_prepare_enable().
swrm_runtime_resume() ignores the error, enables the main IRQ and
accesses controller registers. Runtime PM then marks the controller
active, so callers can proceed with I/O without the interface clock.

Return the clock error before enabling the main IRQ or accessing the
controller. Keep masking the optional wake IRQ before the clock call
to prevent an asserted level-triggered wake IRQ from retriggering on
failure. Unbind can proceed after a failed resume, so disable runtime
PM during remove and release the clock only if the controller is
still active.

Verification covered source review,
arm64 builds of qcom.o with CONFIG_PM enabled and disabled, and
git diff --check and checkpatch.pl. Runtime and hardware reproduction
were not performed.

Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/soundwire/qcom.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index a4cb62897192e..0274957d1e48a 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1787,7 +1787,9 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(&pdev->dev);
 
 	sdw_bus_master_delete(&ctrl->bus);
-	clk_disable_unprepare(ctrl->hclk);
+	pm_runtime_disable(ctrl->dev);
+	if (!pm_runtime_status_suspended(ctrl->dev))
+		clk_disable_unprepare(ctrl->hclk);
 }
 
 static int __maybe_unused swrm_runtime_resume(struct device *dev)
@@ -1800,7 +1802,10 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 			disable_irq_nosync(ctrl->wake_irq);
 	}
 
-	clk_prepare_enable(ctrl->hclk);
+	ret = clk_prepare_enable(ctrl->hclk);
+	if (ret)
+		return ret;
+
 	enable_irq(ctrl->irq);
 
 	if (ctrl->clock_stop_not_supported) {
-- 
2.34.1
