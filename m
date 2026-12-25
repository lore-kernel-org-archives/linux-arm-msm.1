Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185335;
	b=GO1qpSnPOqj07eRvzInsVdm9oEeGg1JNbcGdUMQGy4xTSfE3lSN9BhFVH9h8kPRX2f9y
	 Fp3enEsJjyqTC3iZPhxBFdBHDV8goZLWMFmnVQgTLYfln9DIPI8i+LFT5atJ0gL2eIyqX
	 U3VJ/qUWFbGJB+HD7Tsv0QKzmTHbhOCZfzukwY+t2KqmYnbrYKWkfZIDvynzbpPSkIIlh
	 0CgvTf0X1wIaFr2aCYu2MqedDeNQRG0IQC+b1JmvuyTqyEBdSKEkW5tEXumQBkwoXUIa1
	 qVwue3GitthdBhPrViAZjpWYaxQ2pbt2dnxWdAZ8Atsh1t70BJhH0MRNk7foXjKqIkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
	b=5lv0EYRd62llHkzIaVHgMtig/EsUskSns8nSAZOijdNeqZwT0Jp5by3jHM7ro1yGQZ/7
	 tJx0vjhDuUywLXa98fNz2s21KnI73RdcY6uk7qOuomwS3ngEcE9PzlyT2gPy28OtvHvXL
	 pIpOhorUgtkoGyuMxV66LYa3LRmVkGohcOvUiH4FOsJW3x7nPwvNOUZU22lxK4uXWtTRX
	 U22SIgTW6HxZKQkzQqKJvYg3n7eW9/TXW8+ZlLe3AsjXUmEgNmWEwqs3TKKLP4D45sa9t
	 MNTH8o2bOo/j3vpAXFX2fbyAaSaH0TaGLZFH8mC9ET8p7CFbjIiAFnsUAtpfmTEbM5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmWMTiSs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Epp4fekB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41623606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41623606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmWMTiSs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Epp4fekB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41vX01498265
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=; b=MmWMTiSsIbR0CUcx
	bqrjFMKPUcZioSI8GwwFAM4hrOGBusP3uVlAgM2NhFTMfHBjcKTIZBiutZ5RD94N
	mA+INZhZIPPtDe663Pv5rEgaHxN6d5QSAx8kV4Q2rAeHh7oHoLuG1AZjQb9oMEPH
	QW+8vA7UehY/skHe5o22LI065OoqAMYSKBKxxcULZWY2Niyj3RNv/u+aTlOWbjf/
	Qb1Lq/67mMa7EctxTrq5A8KDWEkhKLNV6B7L97KzaOcbKLEcQomORecgErqjVKb8
	d5fB528+MqqOtVU7alzn4EGaYBykEBT3MtLvT/NVLgoygJupKlbJH8yLh8ECd11D
	GdDbWw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992sc6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a9cf1534eso3262536eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185334; x=1798790134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
        b=Epp4fekBy0QmSEig2NCBYqrTsPZYS50VXuCwvs6L1NQyYWFoLClIJxHMp+HkwGw1uf
         gn5YWX/1fmKLJJLg0E4nABBknygws34V5KX4MwjdLNBzOogKdIy/GGDU58nSLYtRNXLx
         twJWN/itxIo3pgLw9mwb5R3Gpqqa2sEaRZxczqk23Ol3bjdh8LgPKJbN/oCLY/Poe89a
         RJCTyCUEyLdRprciIJL+W1Cpq1VgQzOSaqiRvm5x1CW9l2XLSSVD1LaCDa9m5LWHpvOB
         PU2haoPFkAChTy/zfe7tmeeNOQkkW+70daqneVzvStUNNvbzE//9U/4UbFq1u/I54CC/
         HhvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185334; x=1798790134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
        b=TnadXkvHjwV6Bhf41Q80IZZgvzepGNoAJpOiZVQJdATPahKuwhvgZWKRi8rKI8INPW
         jKPwhrUF0L9nefdqkeFxbRcdn0tvDctaTM/JuHb2Aqh7pIAWD6HLSNvV9sr0c72QjA27
         LT5qdr6WnPPoKcl8a87c/qRoB1ZU7zv+lsXTakeyBjD+8r1iaK0EnEdz3+Zru7Ar2p+P
         jRQTeW2KBes0PCcLaAW7n0JN+46KjFAkF+XnmtT/dBcgIC59X55yUrZjzT2nEdbjnMaF
         nXcxjKjqGc2FVWtHMPyHUoR3gWS5zQxZ4uMBkW1E3Ajwf8fnPbA9sBJYGxFVir44RmoN
         zLfA==
X-Gm-Message-State: AB4q+uHA219k0L7a2hz9CbJKIf/2ysvgR7LWqR5IxGr/JjWW+bFCnfqp
	n9Tjrmd0GJn3+Vhatz4CxiQiKhp7ALnK0WKUckq93iS+CUvnFUOD9y4DQ3jJVnYFtr62FkaGC4T
	076q88+q49tAEs/nTiRupDiTNv7BNFHnNJ3MV/uSpRgnEizR/zpQVOYsQLmo8O2b3GwIr
X-Gm-Gg: AZFdTZcE6/rsYkwNVEkke4xXTlqNdiaNP2eeoSkmFvhFoLgpDAZMBXvZKs/Pw7x53UM
	5tOISpwYeDxHkWzDWGx2lJOLftLUMyUF/oDthZHbQZ+RBn4XhwFuAwGg63kUtVDuBXPj7lB9eRv
	jYvqCuyfnC4ml/uObqtOqxf2jfFEty9WEQ+LvzptzZgdfi80VWdWpyfCi7bm9P7Lz9gDp28Elpo
	oPRiA6ZwzZIbNt8B9BAq7IgDue282UPf8fnnjuZ7CGmOZZkLoZKR5xUosevT4BEm224fu/OOol6
	TpsxcZZImaICPaCoPWUBslq/WiEHZzm2IlemsK+pok0vU6VESuuK8k7IbUHYgh7rwsAKcjOUXWC
	8Ac3KVnVJf/OApmpX4GYKc854o5xuIQSNJ/5bVFDzNLVzBRPonoqJVD+AJPilhQLImtH+vicYwt
	VJaLD+0y3I7pL3aDi3mxq2UJfRyfemr0b0wZH7
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr12059577c88.6.1798185333922;
        Thu, 24 Dec 2026 23:55:33 -0800 (PST)
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr12059523c88.6.1798185333185;
        Thu, 24 Dec 2026 23:55:33 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:32 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:26 -0800
Subject: [PATCH v6 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-1-04ebfb794771@oss.qualcomm.com>
References: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
In-Reply-To: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=1876;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=yep+eRbGrhC72QOhTHP5B9jJsZcmjKg04IbPtidsOMY=;
 b=AHOOWJ/9bo8xg3D2rc0CBazA46aa3XN0nawR/e4CH1Ey0vhduRnGKqe5Y1+DPRPI8e6oPg5r2
 zra3mixP473A903UMmgpj+sRTeyYmBjGvYQAM9HIRcavENptJ3IdWvg
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-ORIG-GUID: 8nBzmtSOPzNbKUh6rNKmSYD3hO_fU6ob
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e2176 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D5s9qnzRQ8v5-tUEqgcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX/vOT+U4EEPr7
 t0IpcTbSOP61IVlS3cueAVokuDpH3/MvD5xjh7Lkru44sYTFxL9Sc9B3S/sNd2IPqXqao5ac5hf
 wlcHmWHtk5kQM+cW760xSid4AQhwXc0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX8Y5EeMoMWrku
 g1J1l0X13ImG+uEGf70+ZOBEHWX8vwYVgS5w+nwm4zaOwTFHPfQLkORV+2DsgzfZjUSerfaM7hJ
 fdEZTUAukztV9+qlEzbgrkaHf6J/ZAf4VfrgtD6b65vRFaw5dgdyLWoOgjDyUUdxN6w4c6QSmfA
 CYDTNaCZ1Uea3OC/XsyXg3iFX9j2bL++7D+KanSvaGGjE+h9iazfyanIdXjLyEV1HyBNO4ieJpc
 ACiHr17hGqth/RJcTSVcsZUCXYasoTDIcJGJ6Y9krUJVdSFJi7vLbNBudDX5573hJFJx478bfsZ
 cyVRyxGAsW1jyIUAAw7Mxxm4ltFFumt2U2el6QmuGz3DLtMXvWac8fSf9m1rY4XaZ0iKpWV6LAu
 XvmMnuOzHSqi24UwbQvjZdI1P+kxjfHqr8nKLhQQPxiDWzQeUg9e0ygkxshCOqu2P7wpQhZA+7m
 vU5LPWXiTTfyFf/4WGg==
X-Proofpoint-GUID: 8nBzmtSOPzNbKUh6rNKmSYD3hO_fU6ob
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250031

A 2-step palindrome pattern is compressed by the "ping pong" detection
to a single LUT entry, so the high and low indices of its allocation
are identical. lpg_lut_free() treats identical indices as an
unallocated range and skips clearing the bitmap, so the LUT entry is
leaked. A single-entry LUT range is also something the hardware must
not be programmed with, which is why patterns of length 1 are
rejected up front.

Avoid ping-pong compression for 2-step patterns, so a LUT allocation
never ends up as a single entry.

Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 24ffe079f221..653391c6f893 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1042,8 +1042,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * "low pause" and "high pause" with a dedicated SDAM LUT.
 	 */
 
-	/* Detect palindromes and use "ping pong" to reduce LUT usage */
-	if (lpg->lut_base) {
+	/*
+	 * Detect palindromes and use "ping pong" to reduce LUT usage. Skip
+	 * 2-step patterns, as compressing them would leave a single LUT entry,
+	 * which the hardware doesn't handle (see the length check above) and
+	 * which can't be told apart from an unallocated range when freeing.
+	 */
+	if (lpg->lut_base && len > 2) {
 		for (i = 0; i < len / 2; i++) {
 			brightness_a = pattern[i].brightness;
 			brightness_b = pattern[len - i - 1].brightness;

-- 
2.43.0

