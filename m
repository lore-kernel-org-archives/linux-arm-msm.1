Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773568;
	b=S7tPT0wH8c2wpN33V3AsjVirTMr2AVn3IRlRyHh4Uv3QbTL3m66QP3VljzO0WE4wkFuv
	 PbQ5yi/OhbKjgrlZUt81e1Bx8QH0A2+DnY60BORfgtLYXfslyg7pFlUKGcI52xelFPFB2
	 EjaesONA5lYhFUrUc5DyZbgUTQYCwFcDA6Y32ImujiOXfKh57Eu6eewxrKTw/pWh61q4Y
	 te1ppq3pM0sU5Eer+qqgnp0tvGq81AlDY1kLTifMLzcG9aanePDG/xFGd3ZGKioC4A67s
	 8xx6qv9Xgdg86vzRGBEqClJLv58/xDDjcSlxsH6v7nZJsJKqO2jALy+TwRsDk9vkuXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8HKtzK/3/42H9viku4AehPgDKSqIpShAw9Th74dcE1I=;
	b=kTJk7stNa70etkXRKUgcFGgFflnqfHh+fN2k/xDVsbYfouO7A+v7oku4fv/WnnjOpZj2
	 1Vu7P71wBIQTV+WXBrzn0hPBbAKYAvCvtzBm5Ty61ZTH/PaQzr8pjuLzNqmRjObQcP80y
	 EmcbccGKXNkTQfyMJ2QbwaCH09UVu71L2uCYgBfaxydujb1ZiXXnZUEvA0iUjnggmz3Mu
	 RMC68dsk0qMazLLaZO6QWMEKKK8pt4pcwkAXoh026GJew3wqsOoLS9xLANnAOL83YsOsj
	 cI/OE2lkmzn6A+OUKiySNggEmwuQMIG0iNJbsZUie7mIrc6OgB6k2crx7swc93NGE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=emwOKaHh;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C20B606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 23:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C20B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=emwOKaHh
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a66so630661c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 15:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773567; x=1797378367; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8HKtzK/3/42H9viku4AehPgDKSqIpShAw9Th74dcE1I=;
        b=emwOKaHhOW16MhN77o2WAshIq5JHsUXqO6uJVi+sAm0LPP0OKp1m7hbIBnAUGs+myn
         ndTDHoHoRmO4NoIXtUwtSWma/kpAM0s2hggWStKkR9DXiPO5iGS4fRY/zSMYUXBg9BmR
         bNBXb1b1ymDlB7YnH0Z5BvW12ZFxkH6xdIelhI2c/H1aqV0+MeG4wgFiBrWalEQxPjmC
         xTLMyoALewXcQBdTDS5SesyA2KsGEtVWvpkiqxfRXdbS3sUCrSIIGneR6AXBUKvK3iNg
         gciO7rqyl6MBgXf0uKE4iQU9k0p0+RBAHJKc4zWj+dhLoqTVtkBRxl+y1Wy7jaiV3kTM
         iqrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773567; x=1797378367;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HKtzK/3/42H9viku4AehPgDKSqIpShAw9Th74dcE1I=;
        b=vQWCBsAYrw4usbJi/v7NnvMZYi3au9Vz83DRFahQqAUg97YbedE627UheUyltzrABj
         9j7WjcGPLWDB6DI59s44Z8YOhOIEvWBm6M72NiF8pLMdy4DrWix7dbmqhgKM5QSQCp/3
         3Vjeo7ZJlAmpv60E1W2JweIgrgZVAIJajOJNvnAufJlbvA/mzIe3B3aAaPONZVH1GQoS
         UaEpNWiFLSZects8X/wnXVIN/HGw8Hhk1mkIRTxObyWs8Su3GD0XKR6MLWCcpLYbgzvp
         f94godXtCNov7DTvgG1/yWXC7Vy3CHYMdmuXBG1pE20yEfM3npkAT+zNFX4wzCL71jqy
         BGHA==
X-Forwarded-Encrypted: i=1; AL+hErEylRQvILvDN57b6NW7w53VuOsi4KY+gNSdw31dI0WYeh35/W1v07G0P23VAc0WPGvhxdetc7FSukz7Yj3p@vger.kernel.org
X-Gm-Message-State: APuU4Z8EmJjSSlhjD8SH3v8uC3DL/VD4nweTfSC7X5uguzuQTwBxKBAA
	R47Aw25I5EAJwGwYb+Gr6b2UTq7oO2Rv1scRIQ+bHUlMKSsRg0TNn64Rn3B6NVG1Ck57qkU8FRG
	EOw==
X-Received: from dlgo1-n1.prod.google.com ([2002:a05:7022:b1c1:10b0:1b5:9ce:e6d5])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b056:20b0:1b5:709f:d510
 with SMTP id a92af1059eb24-1b5fe85be6bmr682108c88.22.1796773567336; Tue, 08
 Dec 2026 15:46:07 -0800 (PST)
Date: Tue,  8 Dec 2026 23:46:04 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234604.1914264-1-elkin@google.com>
Subject: [PATCH] soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup failure
From: Elkin Cruz <elkin@google.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In qcom_llcc_probe(), if platform_get_irq_optional() fails with an error
other than -ENXIO (for example -EPROBE_DEFER), probe returns directly
instead of jumping to the err label. Because devres frees the allocated
llcc_drv_data on probe failure, the global drv_data pointer is left
dangling at freed memory: subsequent llcc_slice_getd() calls hit a
use-after-free, and deferred probe retries fail immediately with -EBUSY
at the if (!IS_ERR(drv_data)) guard.

Additionally, resetting drv_data unconditionally to ERR_PTR(-ENODEV) at
the err label turns a deferred probe into a permanent -ENODEV error for
concurrent consumers calling llcc_slice_getd() before probe retries.

Jump to err on platform_get_irq_optional() failure and restore drv_data
to ERR_PTR(-EPROBE_DEFER) when ret == -EPROBE_DEFER.

Fixes: c708b7141c6a ("soc: qcom: llcc-qcom: Handle errors from optional IRQ lookup")
Fixes: 72d1cd033154 ("qcom: soc: llcc-slice: Clear the global drv_data pointer on error")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/soc/qcom/llcc-qcom.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
index d0d83a317adf..74ff016e9cd0 100644
--- a/drivers/soc/qcom/llcc-qcom.c
+++ b/drivers/soc/qcom/llcc-qcom.c
@@ -5877,9 +5877,11 @@ static int qcom_llcc_probe(struct platform_device *pdev)
 	}
 
 	drv_data->ecc_irq = platform_get_irq_optional(pdev, 0);
-	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO)
-		return dev_err_probe(&pdev->dev, drv_data->ecc_irq,
-				     "failed to get IRQ resource\n");
+	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO) {
+		ret = dev_err_probe(&pdev->dev, drv_data->ecc_irq,
+				    "failed to get IRQ resource\n");
+		goto err;
+	}
 
 	drv_data->edac_reg_offset = cfg->edac_reg_offset;
 	drv_data->ecc_irq_configured = cfg->irq_configured;
@@ -5909,7 +5911,7 @@ static int qcom_llcc_probe(struct platform_device *pdev)
 
 	return 0;
 err:
-	drv_data = ERR_PTR(-ENODEV);
+	drv_data = ERR_PTR(ret == -EPROBE_DEFER ? -EPROBE_DEFER : -ENODEV);
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

