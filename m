Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253913;
	b=rOiFAgif/cBqq7Wsl862W5qbxbA5ufv9aZgp8konf9giEpyKUnykL5A1OBuK2ZVpyC8l
	 2z9hudtYzr5Fk5qQJYQjn511irazkzldV8JXWqwW8eWQkJ23dZzXCPJ09e8NtYKqV8o2h
	 47+yyu9h+MtHV8ssKT4+T3x3aIrexMdMuBojT4WLbiBnpxl4THWEbHf8XwvtKfMt4SVEw
	 ppTceoC8VPNzhukIzEdePx4zevi2jyL2naSXzmtySYeaCfMpanVInj0D5zw4rC4xiUF7b
	 /MJSu0XsQeydeYZC+Tys+NDvRI1A1d9nzOG2MObVDzkcA0lMY7+0xpndLnKqbhtcn8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=;
	b=xocxc/ONYc+mllJBHpHpplrXYuoxrElwUKwy4jKOsoZ8OQyU2zR8OleVhMLS4+I/KnjG
	 cTEBfJRHe2D8Qxh74ZxU4icznX3NqO1crEgPwKUREaxQS3JqNpCKKMwSc6dwIxFhjxZ2/
	 oavgzIstFz/tMKE0Kwhq3nP9kKX/Tetd6MgEBl09ElEb3KyqAzNLwqEsrlsRgsGzN1v7Z
	 nZOEviVCZLULVsoehzNrxmpYOj0PgwcR+hY7ovDNgPj+BWabE8MEKA1UjRIcq8i93YFl3
	 rbfaNoTLc7KhfQAgsdK2Er+JRWfCCwR0eTPiEpF5NL0tmA6rM3qk/KhreeZITX2ekHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4R0fSJH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtvjJkti;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D93606A331
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D93606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4R0fSJH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtvjJkti
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKMS3927242
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:11:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=; b=T4R0fSJH4MVUJ3ET
	nTWSRszE/XhzfwYat8/hU0lE+ooVpE+dUnXkckin9J0XNHU4RN7j3vYNO25nTXmN
	drgXx99Rk+90nufP1Opi1X3eHzlSwbcYSL/SoTkzmjPM5gqJ4gvrybLlAVX5xzqO
	gK80wd/JQctPlS8OKVxGY1p/zXliyNgAkJ2Z3TavNS/1IsNCc82vq0Qp5jowr7hn
	RXGAQKeGTIYYdZIHVs/oIwR1Q5fOKuQiGhfoFoIA3aUYkmmQuWnqI9EtAJk0UAXf
	uVq8XsCnWYjr92kidL/GovuYC7N2iE7lPBvD0Ird53hDxqL+t7trf8uL8un16orJ
	5zDD4Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgkg0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:11:52 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05c68629cso22027085ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253911; x=1797858711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=;
        b=MtvjJkti6DeXkEJqIWeDb4mxKeR5XyWmAvhcA+bx04gCeSBgL0H7DXJ30iaTXQjVB/
         pY6Ix7wjoClMknNjZizBEn12w5kgaDFWeTJsoBp2Sn/PdlvLZ7MUG+SUNPBMFk7K33aM
         VDT+6IQ6JqbDtJXYA7DvcsnDLNviQg5padNSNprW21EVXU/cnP2hKICZ9RHNvRGWrLf+
         KsRwTBHTI4Qt9JqWlUM4JdW9S/9+GWq0rJ0d5b80Af1k0PNpXLrziDw+tUDvKW6X8tDz
         X93E6xrxhqAmVx1qglDonCMLPzujHuXIQCqVViKhei8iOVbl123FB18XYM7oGH4Ee2US
         RXMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253911; x=1797858711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=;
        b=X+XxhhAezP67kSYDFKG12kgq/+6dKTPkDFn75it763jYeDvOc6+n0PZ+VHfl73tQNY
         GuWNhjKM2UxIq663VshihSvXv7lj08HgCFb9b+i6sJpKL+NPF/n+/NirBQlcFysTTzAH
         7qio7jMrJTR5Xcj8IqQ0eoO8HMdSyYnB55qQegM6Q8X8z9C47KU+xWy7oST1NNtbVRBx
         nXWvyT9Qm2Szcp+Crv3FryVqxjgqZSHRrON6G78kv+QoTJpQn0de9XJeNqNhgzs3szQ0
         NJgoai1KDDGP+gbW1CNbojhDM0LE7A5ug5IEK5SWA4jJt9MZy4fTnOJK5H81OfI5kJEJ
         pWDQ==
X-Forwarded-Encrypted: i=1; AL+hErEBF4wOAunBQIniIh+h02AM/teGnA5oONgEU/9GEtgwv0hawFTQ/slkn4DPU/m7CphpW5VHdUSthHKcX4jW@vger.kernel.org
X-Gm-Message-State: AB4q+uEED1zSIzKrlLi5DJzgU9SR/uevtcU7Euq3DxnCDRgtGYHt1+7/
	CxmPn9QS7rZe5oFsV3IZut6AXjzuqBR1XHgwONVbBnUYvVs0nW/hSH5y198W42Azvggz3cTj6pM
	1aJy+08V41HVAJPOwOn1+ogeihZ5s3eRbedP2WrzXVJl8N8R6CPht9skbGINq5ujAz3dw
X-Gm-Gg: AZFdTZch5m6/UCpi5jA/Wrt77f6Aa8sn7/PvjojtUUOs3TTHAhFUVNAIPMJiZBprkA5
	n2hAsOdTf0wIBCbUbH3NLyzljG1AN+vgDKos46rEs6ynGYISImbMjMdcN2paLVOk7WZ6uAPGWGQ
	vQ/F9jVwO/qmP+J6Q0Gaf7d8HEhPnDISYe53eAfSNJyWB4acmYA0wjUjmU04dkiD/FqH0uquQEH
	odeVxfT1KbYhvN1jEAHTZm5GBdXRh/NgPl0hWmre7iI1DycIdA0IcRYCPFiZsdjYfgsQ+oTXt36
	qJi/x/SZJUeEaxkSsRRH0qxjo9C3SPkupvZ9KbRaxTUqbBpSw8bWkXSIc6vKnruD5ZiWcNsccvy
	UOm108ybDUWhRZZvIukv8bh4sCWENnhkVMrzgs64cw2sNNzhMwEoD+siagQcOZ7qzbWsx7K2zA3
	CURURoEJxI6quYHxUVMd8ha2wrQQNRQYrZyoP2/DdC5YolVUH9VljIz2fHxSkduw==
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr50155175ad.37.1797253911377;
        Mon, 14 Dec 2026 05:11:51 -0800 (PST)
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr50154805ad.37.1797253910916;
        Mon, 14 Dec 2026 05:11:50 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm44648095ad.74.2026.12.14.05.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:11:50 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:41:02 +0530
Subject: [PATCH v5 4/4] remoteproc: qcom: pas: Add Glymur OOBMSS PAS
 parameters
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
Message-Id: <20261214-oob-support-glymur-v5-4-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253889; l=2115;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=cjXipNxg73IuKSeIFEXmN/cOi5Zj78a25Vr7OkF++Vs=;
 b=DbPbd6ouRawYR0uw8Wu8Wupi9hUmFZA2/k5R5KJNzn3qUtM3GCmSwh8aBP8CjZhdGV77r0uUa
 X+ThxcSPRawCQbmMHOA5L2nBS9aU//BT2UH5fQdcEISW0Zd74Bq+vzn
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-GUID: v60hHucblXeiRAX8Dv5Pf6ggjWnfw9Ni
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX3UH3oE+QtcUZ
 Vc4fEl5c0/2MTMUq1KY63x9/8ys4BdSQ5nQ/Y3cnme1OFlVNumKpeDdtb2LFRixpqR0LH9BpACr
 LGmt5VdjP2+vrLRSei4wW+wlcQvz54SnywB3wpWHfnEVg3dbhSytdwDk3jZYJKSe0Lq2uZKPAaK
 uN+8l+wR5f+wC7EvKqOjatfxD09L+Wn/cOh6/Bmv+jDkwxjMnY+85oxnkdvsJVHvNySWjLiaoYt
 pF97XEbedMKYRuT1euMJ0BckK9r2L8otW2wcBVfcAA0pwpCI4+98ZPC4vljwd2f4Mh/8kqJh+Ym
 ubiutBXXEay8fOjNa1hDrJYTuU0g+rFJ4a+7NNiTUiqa4D6yN6TmeJ21MRv+AvU6kqX35ZyWZCD
 IaZBfjlMsHNTE9wVmooRnsLvFedqdqcwArzCSj9xavVMf4DpyomYKOoKy8SwZI1Ba/xT3XQ6AuD
 +Fu1qcJFehk3Sd305Rw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1feb18 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=PB0afdDVj_GKkQGSUhQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: v60hHucblXeiRAX8Dv5Pf6ggjWnfw9Ni
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXz9ErNoyddcln
 oD8lQoe9Rep0d2h3E5B+CRki7aG2s0yToGgla7xaJTFE72Dnh1rogl3csCF29ub20XZMZblSxKf
 d7Z+3lSA85KguaBBXBh0yGMVjYkhcis=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

The OOBMSS consists of separate OOB-TEE and OOB-NS Zephyr subsystems,
each with its own firmware, DTB, and dedicated PAS ID. Add support for
the OOBMSS PAS loader on Glymur platforms.

Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 3600c33151bd..2198965feb8c 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -2211,6 +2211,30 @@ static const struct qcom_pas_data kaanapali_soccp_resource = {
 	.early_boot = true,
 };
 
+static const struct qcom_pas_data glymur_oobmss_resource = {
+	.crash_reason_smem = 669,
+	.firmware_name = "oobmss_tee.mbn",
+	.dtb_firmware_name = "oobmss_qc_dtb.mbn",
+	.secondary_firmware_name = "oobmss_ns.mbn",
+	.secondary_dtb_firmware_name = "oobmss_oem_dtb.mbn",
+	.pas_id = 0x42,
+	.dtb_pas_id = 0x43,
+	.secondary_pas_id = 0x44,
+	.secondary_dtb_pas_id = 0x45,
+	.proxy_pd_names = (char *[]){
+		"cx",
+		"mx",
+		NULL
+	},
+	.ssr_name = "oobmss",
+	.sysmon_name = "oobmss",
+	.ssctl_id = 0x21,
+	.auto_boot = true,
+	.early_boot = true,
+	.needs_tzmem = true,
+	.decrypt_shutdown = true,
+};
+
 static const struct qcom_pas_data glymur_soccp_resource = {
 	.crash_reason_smem = 656,
 	.firmware_name = "soccp.mbn",
@@ -2284,6 +2308,7 @@ static const struct qcom_pas_data eliza_cdsp_resource = {
 static const struct of_device_id qcom_pas_of_match[] = {
 	{ .compatible = "qcom,eliza-adsp-pas", .data = &sm8550_adsp_resource },
 	{ .compatible = "qcom,eliza-cdsp-pas", .data = &eliza_cdsp_resource },
+	{ .compatible = "qcom,glymur-oobmss-pas", .data = &glymur_oobmss_resource },
 	{ .compatible = "qcom,glymur-soccp-pas", .data = &glymur_soccp_resource },
 	{ .compatible = "qcom,hawi-cdsp-pas", .data = &hawi_cdsp_resource },
 	{ .compatible = "qcom,kaanapali-soccp-pas", .data = &kaanapali_soccp_resource },

-- 
2.34.1

