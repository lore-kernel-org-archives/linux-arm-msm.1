Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913370;
	b=nP/fvTN4j/nR+e5xLgYEeGz70WdzCIB+C2EsaU/312JWn7fiuSAeOt7jTohUZrje6NG6
	 nLwOTMSF2gJCmWKvSSB9LUx/j++spfDoXJnbKgbq3VzOUzepfTK9I6B2Dn2JDmQkEprei
	 rLujnSUIvs25YjmawGVkYi7GN+oeiOCi9Ch8Sd1iWY2drzB4yKWqNvct9R22er86aSEpH
	 aIYIFCRxS18WgeKYS7/7RiFmRcqeH2ZxiwcR4exKL/so5QJ3utt/uBlVyE9KFaoTJQLqn
	 VMOVzIzplkyXLPHixb9Xh3DNRhVjW/swfT5Lcbnpm3lbdf/yIHQ5K6EK1TeKcgKQDtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xcNAUSRp1OaRyGkqbHRelMx2pewr+pMlWKstkynO9Uc=;
	b=LvhzDVfivW4omLNczwsMvvWPI566IQzqXxpidf3V4cn/RSJZDlKix15+Zkq8/MczkQJD
	 uQM26p3b6gpoz+0WccQbSx9EPsucGYcmvwODyblbQiER+XRJwtPgY1Q0DfBYZSaPq4Vdu
	 z2tevyeNGVcDfBJO5XJEMbfsQHTir7mc+2n6V6ZytugaDfqV4qUjHJxv9U6nNYvo3pXgH
	 HEK7lVjTy25NZEBu8PaD5ISXWSHSTa/6J5U/e6CyebTLZkfFffkWf+/6fNxqjs5snijOV
	 i0fFqdupV++lrt+I1nmJvOIYuLM9X0ImrzNR3VvsUHOjK/BLvpWczA46yCjDBzBiyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VdhwE50n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VIZbJcyH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726A5606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726A5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VdhwE50n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VIZbJcyH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWx5s3228281
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:36:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xcNAUSRp1OaRyGkqbHRelM
	x2pewr+pMlWKstkynO9Uc=; b=VdhwE50nTPNN3BYMtFLY51ow7B2esLQ40xLPz9
	dHQvbOnEPe3a7tXIwatLexfAJF9bVzIL7U/yMB9dKqMjs4H3l/Fu5N3o2sgpgIBS
	ZMNffp0JTcTa/Ay56zrCj68LrR5BM3ydCyVaeTpKc0hBvHjuAAm65VyxuePK/Xib
	6YVLzvVWQS4Hl51kho/F4GmA5LyI/k8bNACipicjjIUdlN2Cb2Xb+krAkDsBHNVs
	ua/jBFKfEtLuhC+H+pEPBJZO+dLcsEH866hJLQDvsz1e4jn1pVW1bouEXD5b4RAR
	6Axn/L4290zeR8bHhQquyt1vbKtlymDGZDlO9G/+5yTRdFEA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg80dy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:36:08 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso419488137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796913367; x=1797518167; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xcNAUSRp1OaRyGkqbHRelMx2pewr+pMlWKstkynO9Uc=;
        b=VIZbJcyHLHEq4zDY7e9gjimlqoyg2klRn0FcwwUjLhL5tIl5yA9yA5/DJaBENSnj7H
         gFGRY4p5kKSZFPqd7QMnzdWk9KszKl/Uvdu/Cds6xbPnKjZOF/pGJeBLBOfV3zGc6n9D
         EHRlmsGY6xja/IUedEopp3rPWiwzXF5+GNXocLpTMsjvVv/uMLf98YsR8iYt4rrEJjz1
         n8FvQ3GPGwnj77ugM2BkThV0byj3+3sZq+r9e1cTIHBne/guEFCQlZx8hIVda6psP3JD
         PbXdO9Z3lXZHMzg+B1/nOoMeTkXv/ku5uI6sIBHTcFfmUyzxHSz7QbmmwX0AdJK6U2kA
         9/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913367; x=1797518167;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xcNAUSRp1OaRyGkqbHRelMx2pewr+pMlWKstkynO9Uc=;
        b=iNOPrCBNidNCAcjyuH7nQNqTsh97qSRV9AO+jHDeKdYEIhogxV2DAewBZyPFW0dpnn
         MGQmV+3M/Upfb5Yujs4BrHlSf2EUZuXWUG7dFih/+9SOwBB9Frs6xqPvYwtt33Fk3Tbe
         eh1vwHnxheeeYD8W1t4QTrQBm6RGHI110ukMIK39mPP7mWtP95tB1M1nI7Fp4E3skLhG
         oYawBGcfn1P5HkGtZC68RIWSssE8r+bXNqstAmlmHrKVBu15+Cx8CiwozE3/obyj7Jtv
         z8DEwVH8WaR9MF78CRBbphu9kbPIwqWQim9ikTxXh1dv48chZ9dur+k8Mt/XTvw8wHLp
         CsOA==
X-Forwarded-Encrypted: i=1; AL+hErEPnukPIsdJuhxeSijEJpsdXx9O0m0kVcEnukAaT9qRrkpuEm9qJgKUDZZDagrGkWfMrsCw9TWv/RYpXPJv@vger.kernel.org
X-Gm-Message-State: AB4q+uGkiZk3WObly35TqsA+9SuVSsBXgnDnOSskn+2XWWyY/eUK+vb7
	NOKpLT4h7uyML6hORIzbciR2EKZJEtOTifWgiub1EuYzeyM2TtKh3y1AvuWcJswxGtRsnrapIOo
	CbpgKUQqKnyWbmJKZhuXZDXw3cWyUPG7tCj+mb7xTzYFAcD6GafSlfAwtG7etHuRLI1oJ
X-Gm-Gg: AZFdTZfpSUJ2gMbKCCcXpS2A6F4EYdXgeExlUBnbdb+1Fxlf7bdMgNbzWgtE+P2NR37
	uWdD+Ryea71HbkOSo56vmFfGhN25DRJZ241WmXYCLpmOXJbouIeqblgww+ZkVvgt1L/JQX4kPBv
	DUIBnhf0elG1ExVh/vYmzf7gsZXyHJyA2JiOAqeFeib1g0QP5mbh5i0DLrgBeKA3zPtt4MJ2fSL
	mzO8BOfQpMYdZx3kldcNORit1h032EmjUvVcrOwPnq+CtnfbFdT2rj4bgBfiB/zlVsAFpr67KeU
	lU2Lug1sOeTjoNT28RPcisSsyThGgqPdZMtX2+Bf6qMNnXr0wOMiVg9p7Ipcvx+7fqUjXoaslWX
	UBbxG2Vy4W7n64C63++Op0dXMvQyVTpjGHnO8Sne+9AsMBleoMCORV1Ee
X-Received: by 2002:a05:6102:160d:b0:7db:1d13:9705 with SMTP id ada2fe7eead31-7db48f57673mr3632349137.24.1796913367217;
        Thu, 10 Dec 2026 06:36:07 -0800 (PST)
X-Received: by 2002:a05:6102:160d:b0:7db:1d13:9705 with SMTP id ada2fe7eead31-7db48f57673mr3632313137.24.1796913366486;
        Thu, 10 Dec 2026 06:36:06 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm68122435e9.4.2026.12.10.06.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:36:05 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:36:00 +0200
Subject: [PATCH v2] irqchip/qcom-pdc: Restore the configuration when
 resuming
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-b4-irqchip-qcom-pdc-restore-resume-v2-1-62f8126af1ad@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OwQ6CMAyGX4XsbMk2dBBPvofhAKVIjTjYgGgI7
 +6G8e6lzZ/8/b6uwpNj8uKcrMLRwp7tMwR9SAR21fNGwE3IQkttlNQZ1EdgN2LHA4xoexgaBEd
 +so7innuCvNXyRIiEphABNDhq+bVLruU3+7m+E06RHBsdR8B7/2JRsfcTmn+EiwIF1BjELC+Uq
 eXFep+Oc/UIB30ahii3bfsAb8G30e0AAAA=
X-Change-ID: 20261023-b4-irqchip-qcom-pdc-restore-resume-7f205eccec68
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5430;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=lY9YydX6k1QhLH/2nUckIVMIebvybZDUHYT+iRp1DaE=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGrjUfJfEC2Vv6SAF7OmAL2RavGanOlCT0IhoA
 HKf8/x1nkSJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxq41AAKCRAbX0TJAJUV
 VojkEAC2uFdKRjC2XQ2a8x3Ktyk5HS9A8FR6IgeF/rlWMqCPVkAXYiQcrnfGKj8Ht5Pp9u1NVIg
 KHKodUS9tYZzrhPY4Ctn23wxVST7HMBKQu2QboIKvDknHIWVHDUc0GE+b+mePN/W53qEvdruh/q
 auSX40TV00SpihWJinJyKnm5G9n029iLyKcvjR3+NVA08sulU/vWDnH07ugkvSa9UPyYr3Fqks3
 3iOGUBpW+dnHtjfElHSyfOKfiClkzx5u6fxi+9kMfbVQ4R4oS8B9JAFHhQWTaMLj4thh31eUuar
 kbH+9x2a2T+FSlxQfwNWrJrHMT+rXv6Tb/rtVwgr0g7UxnPg1spudr4oQ4bEgFB1PCODzrYZ3c1
 YuEsTClbmLPok6m2vgKfQqxcbC0dgZjdM3HD5x6Y74rsMCVXiLOGVL3XyvbzQKe8BTmj9Wz+3ak
 12UYzCr7YdYOLi8d7IQEZD89Zcj3d0gFeIKyqAjfEsNJ5BB+v5mLDwFrRmJ0JSCiOcL2zyR5ZcY
 t7US6kQmiSad3p/mDBCC2n/AyV7d6lpI7mrRj/hAChi7ueXqjehfZLSq31QWZ75Sq37UbF81Nmb
 N0p14keDldsJu1zWLBmsuSW2fXPeB3X81Islny7gCvGAP2gUUf54J7noy7DWu2IHAv/yC26j/Nh
 5jUIPbPP34FwaSA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX6h47Koo0x/nh
 N22dho/chE6IwSd8YZhMQPEQFRUe43Lr90bbotD1CZ6BKeayYHI5niJIftGc3WOIjICIGOtLVn1
 8YC/6mCS3c7FarfEoZbksqsuMz91wqsFMHenDKYogHTWrIu7AE3QYF9pp7rlhFL5Gh5Eqfyx3if
 lenOHmnXCgK7coerwp7NeAcVfFDiRtp2Y4PT+NcfU5ZLKGA6qBMt9YeKn53VNnzQkz1Fcax9QcT
 vanIZ/LZ3S/xENGVh1Eo+7+6uUAsMvzkZxoYlfTntw+hWZG1zBcABdKzpKYDRlRpzIYmKDSrwro
 CKIAbvHekzvwdzmRfrYkrdZDZvXRSVOPiwzC7e1qbJvEqVKOy0YY0YrgCitEVjs+qegcca3KHBd
 F63Njl11iOsk52XA8LkfLyIVTdm9bAfMBPXXEXP70rWAHZFyhvmIBPYAn6OUe8wOIXUF/7ciikc
 JTZkenuouA89aapBJkg==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ab8d8 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=Ki0s1ZjzMC-ugNsPGPgA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: enegEPn2Xk6HrM7EOTpPTQy88dN7qEUW
X-Proofpoint-GUID: enegEPn2Xk6HrM7EOTpPTQy88dN7qEUW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX+YfsX5rkWsu2
 gk0N2vg8phSGEmDNNFhbqTEFm/U9rO24bfCqdFUs9078v4SbPPCxzfqqXXcwjhiIoDlg4+ySEZo
 zLnjwtpQBhquz4QVArmDyc4bGWUMKCw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

A hibernation image is restored after a power cycle, and after the
kernel that loaded the image has set the PDC up for its own
interrupts. The restored kernel then runs with the PDC configured for
another set of interrupts: a GPIO interrupt it uses may be disabled or
have another type. On a Qualcomm Glymur CRD the EC interrupt, which the
PDC detects for the TLMM, then fires forever:

  qcom-hamoa-ec 3-0076: Unknown EC event: 0
  qcom_ec_irq: 20501 callbacks suppressed

Restoring the TLMM configuration does not help, as the trigger type
and the enable for such a pin live in the PDC.

Save the IRQ_CFG and IRQ_ENABLE_BANK registers from the syscore suspend
callback, which also runs right before the hibernation image is
created, and write them back from the syscore resume callback. Keep
the latched GPIO status as it is in secondary mode, so that a wakeup
interrupt is not lost when resuming from suspend.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Declare the loop iterators and the per-pin variables in the scope
  where they are used, as suggested by Konrad.
- Rebase on next-20261209.
- Link to v1: https://patch.msgid.link/20261026-b4-irqchip-qcom-pdc-restore-resume-v1-1-ed6cc37816b0@oss.qualcomm.com
---
 drivers/irqchip/qcom-pdc.c | 78 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/drivers/irqchip/qcom-pdc.c b/drivers/irqchip/qcom-pdc.c
index 60959c9e3231..8adaeceadd05 100644
--- a/drivers/irqchip/qcom-pdc.c
+++ b/drivers/irqchip/qcom-pdc.c
@@ -18,6 +18,7 @@
 #include <linux/of_irq.h>
 #include <linux/soc/qcom/irq.h>
 #include <linux/spinlock.h>
+#include <linux/syscore_ops.h>
 #include <linux/slab.h>
 #include <linux/types.h>
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -27,6 +28,7 @@
 #define IRQ_ENABLE_BANK_MAX		BITS_TO_BYTES(PDC_MAX_IRQS)
 #define IRQ_ENABLE_BANK_INDEX_MASK	GENMASK(31, 5)
 #define IRQ_ENABLE_BANK_BIT_MASK	GENMASK(4, 0)
+#define IRQ_ENABLE_BANKS		(PDC_MAX_IRQS / 32)
 
 /* Secure DRV register to configure the PDC mode via qcom_scm_io_writel() */
 #define PDC_GPIO_INT_CTL_ENABLE		0xb2045e8
@@ -121,6 +123,8 @@ struct pdc_irq_cfg {
  * @enable_intr:    pointer to enable function based on PDC version
  * @unmask_gpio:    pointer to GPIO irq unmask function
  * @clear_gpio:     pointer to GPIO irq clear function
+ * @saved_cfg:      IRQ_CFG registers saved across system sleep
+ * @saved_en:       IRQ_ENABLE_BANK registers saved across system sleep
  */
 struct pdc_desc {
 	void __iomem			*base;
@@ -142,6 +146,9 @@ struct pdc_desc {
 	void (*enable_intr)(int pin_out, bool on);
 	void (*unmask_gpio)(int pin_out, bool on);
 	void (*clear_gpio)(int pin_out);
+
+	u32				saved_cfg[PDC_MAX_IRQS];
+	u32				saved_en[IRQ_ENABLE_BANKS];
 };
 
 static const struct pdc_regs pdc_v3_2 = {
@@ -659,6 +666,75 @@ static int pdc_setup_pin_mapping(struct device *dev)
 	return 0;
 }
 
+static u32 pdc_last_bank(void)
+{
+	u32 last = 0;
+
+	for (int n = 0; n < pdc->region_cnt; n++)
+		last = max(last, pdc->region[n].pin_base + pdc->region[n].cnt - 1);
+
+	return FIELD_GET(IRQ_ENABLE_BANK_INDEX_MASK, last);
+}
+
+/*
+ * The boot kernel of a hibernation restore may leave the PDC set up for its
+ * own interrupts. Restore ours, keeping the latched GPIO status for wakeups.
+ */
+static int qcom_pdc_syscore_suspend(void *data)
+{
+	for (int n = 0; n < pdc->region_cnt; n++) {
+		for (int i = 0; i < pdc->region[n].cnt; i++) {
+			int pin = pdc->region[n].pin_base + i;
+
+			pdc->saved_cfg[pin] = pdc_reg_read(pdc->regs->irq_cfg_reg, pin);
+		}
+	}
+
+	if (pdc->regs->irq_en_reg) {
+		for (u32 i = 0; i <= pdc_last_bank(); i++)
+			pdc->saved_en[i] = pdc_reg_read(pdc->regs->irq_en_reg, i);
+	}
+
+	return 0;
+}
+
+static void qcom_pdc_syscore_resume(void *data)
+{
+	for (int n = 0; n < pdc->region_cnt; n++) {
+		for (int i = 0; i < pdc->region[n].cnt; i++) {
+			int pin = pdc->region[n].pin_base + i;
+			u32 cfg = pdc->saved_cfg[pin];
+
+			if (pdc->mode == PDC_SECONDARY_MODE && pdc_pin_is_gpio(pin)) {
+				u32 sts = BIT(pdc->cfg_fields->gpio_irq_sts);
+
+				cfg &= ~sts;
+				cfg |= pdc_reg_read(pdc->regs->irq_cfg_reg, pin) & sts;
+			}
+
+			pdc_reg_write(pdc->regs->irq_cfg_reg, pin, cfg);
+		}
+	}
+
+	if (pdc->regs->irq_en_reg) {
+		for (u32 i = 0; i <= pdc_last_bank(); i++) {
+			if (pdc->x1e_quirk)
+				pdc_x1e_irq_enable_write(i, pdc->saved_en[i]);
+			else
+				pdc_reg_write(pdc->regs->irq_en_reg, i, pdc->saved_en[i]);
+		}
+	}
+}
+
+static const struct syscore_ops qcom_pdc_syscore_ops = {
+	.suspend = qcom_pdc_syscore_suspend,
+	.resume = qcom_pdc_syscore_resume,
+};
+
+static struct syscore qcom_pdc_syscore = {
+	.ops = &qcom_pdc_syscore_ops,
+};
+
 static int qcom_pdc_probe(struct platform_device *pdev, struct device_node *parent)
 {
 	struct irq_domain *parent_domain, *pdc_domain;
@@ -764,6 +840,8 @@ static int qcom_pdc_probe(struct platform_device *pdev, struct device_node *pare
 
 	irq_domain_update_bus_token(pdc_domain, DOMAIN_BUS_WAKEUP);
 
+	register_syscore(&qcom_pdc_syscore);
+
 	return 0;
 }
 

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261023-b4-irqchip-qcom-pdc-restore-resume-7f205eccec68

Best regards,
-- 

Abel

