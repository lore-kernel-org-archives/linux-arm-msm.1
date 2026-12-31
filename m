Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709906;
	b=4TUI1R82YlELoW867Q27tvMiBYhVgAe6LMS5ydf0Gs9g7pdJ8c4XHyjPqDe3WOEoR3CA
	 CqYDxu/VP6o2nY0L5YacDfAs5IijiFRgZHavWsB0r7vCluP6z1oYURdXVhVN3fjwMbikT
	 OnYbXZdmAbgAocbGikNRSilqqJJfYg35ZtimR3iWNOsipP+XgIxY7bSma5FBjQXn7CBEg
	 oBjnHZyxdVh2SDTKIFo2ZO/c9zw+HsCkZHiBT+EcFolKZ9G/kvI5La5CdFqiJCKvn760Y
	 1iHG498PwHX+dR3529zxBLDYyCQLnFUSGVSW8LGWx8owIRvvCCMVS272qdy9NcIPhtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
	b=jwXUrPulOAuOJqbbI5L20n5LFSPJsb3j3kluxbN+hwEHSBgUF770yg9AXCg7zXpzxqNa
	 /BWVlB47GeCNAmskqKmrlZ9lwv3DbwP6EOnl7ee29yMDijvq0iFYJ70fKmhFqUCNTQaN9
	 6SwpSz3SsNyAxce97QIiTtyXaIjj5DoAyeFPJPJnYKw9FOxZfRyPgHKz87hoeDaZXZojp
	 EOXS4j+mlRRTgCemQ4F4t45JCDFRUOJiv4Mpu8kN6vz7ZodZJMu+7xMhYciVpDaw5SGHR
	 bGYGDh2tZkeB9YJl1viXvGJILAnmjMvKSjX6KPJ1JOjw/5JRp4EQ7S4kQbVtse3iKKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=An97iuFQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9039D606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9039D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=An97iuFQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VT3Z1586854
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=; b=WKmqEt4dHol4X8GK
	8fwtQKEIwLe5M+m510BEX9MaC2+Lwn4iee2xQocbyE0PFYbRS7MguHPCmko2IgZ5
	rjJo9KBOpoF3XJkqfV52Jlpq1JVlcvOb3+mrKlmHB4L/CTl+liLFwkw6r3Vwv0Uq
	MLfDMBACG2LhEtP7WZp/RhpFJGF4NwKIxcLC7XHnXvpFBRVPqGOenucCSGYNmuuY
	yXiFhMEgBtCTT5iigvyAeIkJL/+osFU5CGlwfUNYqduJm43IygqohJM2WiGem7NR
	f+sk1ynifL1lNOZX38257TEmjmQuPL9BjY5gmTtlYcJAw+9JNWv8hP+oBJH254NU
	tzYy8A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3afby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc0ef5835eso8125811a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709903; x=1799314703; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=An97iuFQmFiLkbkdylD79Y6aBmZ/fXJHvN4MHM0fSJEHJmimJl7Ky5sN7aoEUVXYEB
         thsB9o139hHGAtDaT7hLmZ7F5HX9hDMAPK1vLLIT++04t1yzFYa9oXoDlUJKY+UEMvBz
         qeL6sAZig9VVm3mPIDltsn2669TP93HW1KDYNE8aP3g3FC4KVsMqOqTHETDX1wR6HKja
         DtEK8a6lTElyIlycChO9jnRa/sohhFdiEkUNWlx2X5g3IEiy3lTqWRBNqO6cEEDb9BNa
         3OMBdHM/ic9+tjYKGA9+kwflbVXvkm4Fu+oGGiqm1Y5V1ajx3YEHPvsxi0kqg8PXZAea
         lJOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709904; x=1799314704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=shAphDSbmebxYJ7jFaf9wxEBP2jkCjwFHSOr2e5X68+ClAZtD07Tn4UcNYefsXlaKg
         gDE/+hqgg6RJsR9EDXnmxFyIEHdsNPZaKMSIWtKqLvV0T+KoGe6S127cdcHKwkqwv94W
         n3fCIJ9YSLKNGReWO/Aj15jH/WgrYQUDCBw5kmh6KYJ5yeXpUrfgWebeus1Au7e5skbH
         v2PPtpwaBNyvG727dlDy61VSNeGMzsMfcjXBY0Q6sPK/TgSDZIguIQbEnhLV3OVSIqSk
         B5/S2WtMKq/ATpQqcgUkPSM7JbBJlg5zXYjOTKwx0UE1Evp1DE619xeU1lwSNG+njX1e
         4usQ==
X-Forwarded-Encrypted: i=1; AL+hErFSZ/89ixZNbvSwkUOFna0wt2yxMSqPdtSbA0AAJJbKBtLj4TXDAfN4zPKL7/pk/7HKEPwos49i5sLyNVig@vger.kernel.org
X-Gm-Message-State: AB4q+uF/uN5mYO11u2P40WKm1kI72ZjMvVelLHmAwtaERvPrsefKqaoY
	AOxSS9H/9dwPMtbCRAw/yH7KAMa8s+GTC00BWUgcdPhSUng8A3ROOe8cmYEew5FPVVieV2GYBVv
	LUZXQO4FjlTq69qX1eRZ6sLIwS/zg9yVUq8GVh9a9A0uNzuOjfGzqPFLDpHNsgUI9iiD+
X-Gm-Gg: AZFdTZfWbcpp4L+1BkuOYuiVNclY1HV4348TaNk5Hz+Di3djRCmnImNcgaCB3FlU2ZC
	Nxi2Eo/h/1W6gw9flWUI2eypJMubDpFSwmp6vfJKqdpRaBjlMfPaszDgXhrVOmwJOKXIPtDStT+
	PrpZd0rjt1H414u+8tttHv+h1ietKe9PODyoD+oC3w7o8nKuinhmtyiTG+WiQ2g+iCyMFFt7ebS
	cZi9BcJ1E0axRpuQkrPZg9wFVkHjgRZ7SMn0EWHjO/iYGPWcEETQ8fiEEjwsaniKCeKOWYPSaOq
	eYDlVqZ7vGUefv8sJmtO9M9PM4XSVwMMxSfUIGznUwgc14ST6oQEXo1XLrPAfJOfGzOl+UjtN/P
	HyDMdR/TBFTYbsIyNhLuJWYwZVz/5P21/M0AdQt1szBXuf8l2EeNdY9RKvTLIDhXkBa8Zl7O+xz
	w/WmY=
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997845a91.31.1798709903491;
        Thu, 31 Dec 2026 01:38:23 -0800 (PST)
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997829a91.31.1798709902961;
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:33 +0530
Subject: [PATCH v3 03/10] iio: adc: qcom-vadc-common: refactor code to
 limit code duplication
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
Message-Id: <20261231-pmic5_gen4_adc-v3-3-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=4878;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=RO3dQLmXzBNzs03Zb40f4dvmPVM24RLMoYQHVw5Upng=;
 b=jmkpvmXRw+U9/ohvuxNRfrAxIqU/J5Dg1XFe1zgFin0lG9Dy1AVd5vW/hXKbUoE37PQlnanxN
 NIwsKaS0lf2BJ/k6YoucmI6ahFDME5poz99De4CIyCUvrRbQ9brI4l0
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b362290 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=rNv69jze3mXwmMNHrWcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX6A+Z3SY/9htm
 bKZCNviVdxv/0vA4OEv38RzJ86eVJo4w29FrMDLkKLoP48/IeV2UpDvrsV3FRvCR6p/zPefkWLf
 q6SNoQ+3IRh7lSm6wqv3e6OMii5VGBU=
X-Proofpoint-ORIG-GUID: 9LdEZP3DBjGBfqcY_9ZjszNiIJEuhQW_
X-Proofpoint-GUID: 9LdEZP3DBjGBfqcY_9ZjszNiIJEuhQW_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX+BCZZSU1KtMY
 Nwh/F552u6JRK444/zPIYKPVTXh69wv1kuXO7sgX5wgDtG3d1UYst3vnFey2Dy+l1NXPSQTTTdC
 jBTJORkJbWMEgo2j9g9CVX/OxEP8NyBILQP9i4Xxmmyw9ffSiS5KO0Ye+a7664pirUSqkdMSVoK
 3BbFaMWmPLDAz41fWHXdHrUql0GoxitnxZdaR1/6mFq2nBR+cn4Stt1+nGkeJxhJehwWD0wUX/Y
 lskGMdJcx94GfSCdtxrs0t8cMHYgOAry+V99hz/qmSrGqe6YPQohrztFtTjoAz0/wZeQDQLzgH/
 tCkXqv2PIAMZ65NB/x/+KqKZle3C1c5yfCsRctZ7ufKxvapdkjutikznTs3DiqSRQyfXY5n01fx
 BeFk4pnmks/O5yoHz00PeHERuWI6HH4KYApNa6VeOfA4HpDOZtVCdLRwbNqBb+MuXPBPCPLnQHQ
 uHbW3PX/B32lxOwSnMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

Add new helper function adc_code_to_resistance() as well as new
full_scale_code_raw parameter to adc5_data struct to limit code
duplication when converting adc_code values to resistance/temperature.

Also add a default_decimation parameter to adc5_data, so that each
adc5_data instance carries its own default decimation ratio index.
This avoids having to pick between generation-specific default
decimation values in the caller.

These are needed for the upcoming Gen4 ADC support.

Co-developed-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c    |  2 ++
 drivers/iio/adc/qcom-spmi-adc5.c         |  6 ++++++
 drivers/iio/adc/qcom-vadc-common.c       | 19 ++++++++++++++-----
 include/linux/iio/adc/qcom-vadc-common.h |  2 ++
 4 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index 308d431e6217..7c3ec914f0d1 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -528,6 +528,8 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 
 static const struct adc5_data adc5_gen3_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_gen3_chans_pmic,
 	.info = &adc5_gen3_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
index d57ba8526e0c..6608e09028b2 100644
--- a/drivers/iio/adc/qcom-spmi-adc5.c
+++ b/drivers/iio/adc/qcom-spmi-adc5.c
@@ -763,6 +763,8 @@ static int adc5_get_fw_channel_data(struct adc5_chip *adc,
 static const struct adc5_data adc5_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
 	.full_scale_code_cur = 0x2710,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_pmic,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -777,6 +779,8 @@ static const struct adc5_data adc5_data_pmic = {
 
 static const struct adc5_data adc7_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc7_chans_pmic,
 	.info = &adc7_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -790,6 +794,8 @@ static const struct adc5_data adc7_data_pmic = {
 static const struct adc5_data adc5_data_pmic_rev2 = {
 	.full_scale_code_volt = 0x4000,
 	.full_scale_code_cur = 0x1800,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_rev2,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
index b03cf584b165..14843b41d64c 100644
--- a/drivers/iio/adc/qcom-vadc-common.c
+++ b/drivers/iio/adc/qcom-vadc-common.c
@@ -530,20 +530,29 @@ static int qcom_vadc_scale_code_voltage_factor(u16 adc_code,
 	return (int) voltage;
 }
 
+static s64 adc_code_to_resistance(u16 adc_code, int pull_up, u16 full_scale_code)
+{
+	/* Resistance = (ADC code * R_PULLUP) / (full_scale_code - ADC code) */
+	s64 resistance = div64_s64((s64)adc_code * pull_up, full_scale_code - adc_code);
+
+	if (resistance > INT_MAX)
+		resistance = INT_MAX;
+
+	return resistance;
+}
+
 static int qcom_vadc7_scale_hw_calib_therm(
 				const struct u32_fract *prescale,
 				const struct adc5_data *data,
 				u16 adc_code, int *result_mdec)
 {
-	s64 resistance = adc_code;
+	s64 resistance;
 	int ret, result;
 
-	if (adc_code >= RATIO_MAX_ADC7)
+	if (adc_code >= data->full_scale_code_raw)
 		return -EINVAL;
 
-	/* (ADC code * R_PULLUP (100Kohm)) / (full_scale_code - ADC code)*/
-	resistance *= R_PU_100K;
-	resistance = div64_s64(resistance, RATIO_MAX_ADC7 - adc_code);
+	resistance = adc_code_to_resistance(adc_code, R_PU_100K, data->full_scale_code_raw);
 
 	ret = qcom_vadc_map_voltage_temp(adcmap7_100k,
 				 ARRAY_SIZE(adcmap7_100k),
diff --git a/include/linux/iio/adc/qcom-vadc-common.h b/include/linux/iio/adc/qcom-vadc-common.h
index 3bf4c49726a7..81e2f77ad6d8 100644
--- a/include/linux/iio/adc/qcom-vadc-common.h
+++ b/include/linux/iio/adc/qcom-vadc-common.h
@@ -127,6 +127,8 @@ enum vadc_scale_fn_type {
 struct adc5_data {
 	const u32	full_scale_code_volt;
 	const u32	full_scale_code_cur;
+	const u32	full_scale_code_raw;
+	const unsigned int default_decimation;
 	const struct adc5_channels *adc_chans;
 	const struct iio_info *info;
 	unsigned int	*decimation;

-- 
2.43.0

