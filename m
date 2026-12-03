Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316827;
	b=4rql6Bd9/eFKbRBNDSTw4MMIbsH1FydbEAt5HSw3kFC2oYgb8d21GcjrCiI26Y45Md/n
	 eC/vKXBOvTUPGJQlJDZ93gN3eHLGxdb4mZCsRT8BZDSESJH8EHh93gAI5uA2M/KoHD9Sq
	 W/DEQQ5jvINpbNIjX/CsY+ARa38YxUbIPkwbpNP8jbSgHTOs+VVc+fkjNlAh3+FV31nmJ
	 bPPVJNiBCIxhG6HEPGBKWPpziEiGATm5k/fD3p99sNjeQcSOwWS5qAT+gIcBT3UwqADOh
	 +DI9DPMhjvPsZ0gqni84Ythcb2iH0ePMTrwMn3Q2aCi5PmsprFhqnuLgTlZw69dfFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=;
	b=IOav8R06g/bAw9ZFbYhKiCx8YLaWRkZs2NdkilyV1xYqVxUmD08tzA1wEWv7PtcdackQ
	 2rbPN5kqing+wBnBr6fL8E4t4Qd8IuNPotY3Clw4jXGews+d/aqh8oUYYAl0t9ovtJ4ry
	 K0MBrOE6AQlaNmooODnGO+JO4I1F1qK9sOw6xxvh5aTJh71ogcl0bK3FgJ/x4RKt9ZzBF
	 zZCXFy/2A2RfUCSkLS+NOyegXDVCXEnXSJ9lmnug5GhEENL4h+TruvWSpZ7IWkrGQz10i
	 zIJQa3YcCjS/9WmfwtTUyCaBGMzXqAsCJv+t1d3ty549uqJUEIfAMIBlojYxyI/8J+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O58GNat3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyYk5NHS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5217D606A6AF
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5217D606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O58GNat3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyYk5NHS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmKQp3444751
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=; b=O58GNat3m6shBZR1
	/6SKvHG18pEZcXsR6fp/o8R5CoYzcyjZfo90PyHBfe5N2+thAp+zLH0o3mdbiapX
	Hnsjjl3asgh6KMR9bSmxFixaQl8Q6muG4deUGzll6QFH30T4uC6UQ4eftNpvESLB
	RJXO+Q9XB+LjSFnpy2c5n6l776HYxI4TTE/V57/kAzq7I/FB9uHZVYBDKb8GMZB5
	x5rwIIQ0lhgWAvWl5gzAE/GkSGT/7W2yHIIEygONcCZhXKLx1L09N6uHq05cIhYI
	PwN81K/4oxonGvU2kPU2yhmu1GtqE1MA7OCVRarJQbO7cUq0aQRdRDUKodsjMcEG
	FfiG0g==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gawfs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:46 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso22200137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316826; x=1796921626; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=;
        b=NyYk5NHSJDQQz+WCP8wKdBYN3fTHwX/nzNduuOAJjOFrL4qEQSGTB9HnybZfp1+Q7B
         N6Tu3avqzFWDpaN500ELIfpYGyt++56xv/xs5rvmkgrBSNWBVVMHxI4D0lbIrgJdGx3C
         NbNIfX4a06w0nI5V/fDhWugaJTCpHKsJMJZUrFzs5lrafQ73LlUMVsFZZNhXpWY7IGYo
         drsdl5OMM/nNiyHa7bCfQRXDrg9rEa2+ixTuT8BAYyNcj0HZLqPMz0la9eaQ5a2RTJcy
         RqtEJT5KdF5SxtTgbqms5QKoYD2uukqAcJh+LuzNOHLvgZ/Dbess0X6VmUfwFO3eIXP6
         hQIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316826; x=1796921626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6+dn3jKdkGXGDl4VCzmx+r7iPHbi7gi1W76Pw43dmqs=;
        b=wgdy6LwSAyYRHJmwPQLeCrimZItOYsz/w3RYIUvrfgH0tvm+4F3byPH4ecOQWTH+CC
         +xXcQzCKI67/osuFAoAKWdJWS6eYKizydo/28aWhIGst9uSLse22mLU0K2gH+aikkhkw
         eMin8BK4ZMMh/3RU5vD7Tdm7V41jbbTsWMJI3Yi4NaAT+26LJaZUuIlNif9jGPnrVJlB
         1Kt59YZP5w9Qq/lc1bTKSSyqUA3Zz1NLePxM3JGmETL9ESakE851AVNlNruVlScTtMPT
         ErwLurRnFE05jAXtNKFCAZ3mmGzYn5paW8ycWw2pV7L2jylsqQJPuj7k2OgpRuEQGmBg
         7WCg==
X-Forwarded-Encrypted: i=1; AL+hErH/s0OsSIVJvJQX0qdyQWrs2VKtW8W9D18r+zsff5ToCvLCxqjtjVVnpOXR5NNeoGU3Da0SmPRf3g85oqtA@vger.kernel.org
X-Gm-Message-State: APuU4Z8LcNnPptRctGFqSh89AkmsVaEPqHfU3HoO9gFmT5Su6CoaqkIJ
	zLdgnwcPODo2ffAZgeGZCpjUZ2pHGMgeMM4PVHmgsSZtMgUX7K9reCWrlgVgcCtz8+kOd6/O5AS
	QJ31u2sXkmj6f0RGqfYx7qcsA+P517w8TjUyiaaS+JeDZ63DFQvK+4r7soxtgZab+LuwtIEyJ/B
	8N2xI=
X-Gm-Gg: AZFdTZeCoLvf7pw+bM47Q2ChPZduAijxHpMIufGNmbhA0lNOX9QGO0RU2Kb9XFI86Tz
	1e7qVvzdELJN3IcMGCDHWlS3CGrq2EiCx1NsRUhpzFsHdiAZHi04pIqqjIvgtEWl9nsZ7hwbCYC
	6k3rpy9f5QnnLMDxLCWPbD5lMXnMx1nKMszx0hMW6JlKWIGNypve0BADEackA4r8iKwuW39/CSd
	yUzy+gNJuBcRWyWjOt/kGUCHO5oT7wUeYImD1FEMlTzdq4ReX/FXrlKJkJFzss1+3srlYxhd/+3
	DZo/mvME9V7IJFGF6olw7YbVaJvdWWGzsRs5WwVLhJiIdW5y+WgEub/Wn+3sTadCL/0lvZ2rYA+
	KnE/VALiIzvZV/JZzQ3Mwa9+QRVtJnOo+d7V90uQQo9BzBzETNNSr2Zi06qqM9xoKiKVSvSIdoS
	MloB/Lhv+CC0xZcMlBCy0NvOIS/41hIMILMi4Dc5tv/10l1zIlnLlc7+QAfdaFtRRhAqeBEqnTE
	/s79VF8RKBe12Zpy8WrieR2Q0cW
X-Received: by 2002:a05:6102:3e8d:b0:7cb:bb33:8412 with SMTP id ada2fe7eead31-7d73935af9amr29226047137.10.1796316825599;
        Thu, 03 Dec 2026 08:53:45 -0800 (PST)
X-Received: by 2002:a05:6102:3e8d:b0:7cb:bb33:8412 with SMTP id ada2fe7eead31-7d73935af9amr29226020137.10.1796316825081;
        Thu, 03 Dec 2026 08:53:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:39 +0100
Subject: [PATCH v4 04/14] media: camss: Define timestamp registers for
 csid-gen2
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
Message-Id: <20261203-camss-hw-ts-v4-4-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: A_PHzYwRSLeCISYUBR59w2iUqG6BQVzL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX3hDr7uZhjaVR
 ewQFgk85qgX2tA0l7+NZOvSSTZxF0oqkTbMq1SUh/NJc/FjgA/b7sZRDy15Wa6u7lyilkd5QoaN
 I6eA+PQcBzaZ6Q+ul4KStqJImEbUg7cvJpWjZ59bhUMIV5bwT37knsGzhH79okdXpuRawCLmYOO
 E/q7m6Qo9epZxOz4wbhX3+M1+2DJJXJR8lzPz9dFuj+r66ti3RdUfzZqi+Iwf1ancSeJEqpAE+I
 5iqdAceRE/IbIgL7oQi5r+dV+a9MPhwDx1a9eBusK3OiYpGmTxpPh55gFIYpMFcTFuVbKYx/7xV
 8HF9SMO8mU0k0mA6Jt1bp/YQst4gOomaYI9+BpVsCBHkFpzPQXQEtEqEVMiYLHVe79Zry+s7JHj
 hEHpUxAVLLPUcZHGTkdO+QWGvPIA6b0m3mO88tgG/UBOaAqt8H7pwYJVkndWgmYWFFKDT9PCkjc
 e95RUkXwR/X4XDtMi8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX8y95DFC4BwLj
 2kN8U3T2cQfd2UmRa5VYPtn648/1r7kFVqC6F9QxJYf+gR7NcemiFF8Ok70gWwTfi/stJp0gt5X
 AUpmkMcc6fR8s9uuiEOeikrUw1ZqPgU=
X-Proofpoint-GUID: A_PHzYwRSLeCISYUBR59w2iUqG6BQVzL
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b119e9a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=3Wk6MWIrbtHnLGL1blMA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Timestamp registers inside of the CSID block are available at different
offsets from the CSID base depending on whether the CSID is lite or not.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index a351ac4b91728b981fe80e030fcb5ebfdab138b2..85e9eaf78df75f95d5f44f83b45dc7a3633401d0 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -121,6 +121,22 @@
 							+ 0x100 * (rdi))
 #define CSID_RDI_RPP_LINE_DROP_PERIOD(rdi)		((csid_is_lite(csid) ? 0x230 : 0x330)\
 							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)		((csid_is_lite(csid) ? 0x290 : 0x390)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)		((csid_is_lite(csid) ? 0x294 : 0x394)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_SOF(rdi)		((csid_is_lite(csid) ? 0x298 : 0x398)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_SOF(rdi)		((csid_is_lite(csid) ? 0x29C : 0x39C)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A0 : 0x3A0)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_EOF(rdi)		((csid_is_lite(csid) ? 0x2A4 : 0x3A4)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A8 : 0x3A8)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_EOF(rdi)		((csid_is_lite(csid) ? 0x2AC : 0x3AC)\
+							+ 0x100 * (rdi))
 
 #define CSID_TPG_CTRL		0x600
 #define		TPG_CTRL_TEST_EN		0

-- 
2.34.1

