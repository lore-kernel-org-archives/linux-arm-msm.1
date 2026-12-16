Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441414;
	b=RdF3ih96osBVMJoeBXydRE3042ONiKoZccl6Nc9K6YusV/HIpdalfKAjS5fEP9lLSK/4
	 n9iZcKfRlhrejj/jF2oFZimje7kx4i7TNGi5tMtGRv1qrcWF7AkkRIRuHL7b2jF5PZaTx
	 TzQ2CKaZQsB4Ws6sc96uy9cHmgun+g6IQH50qcM4Lw5cMww741kTbgSSE2E68no5Fpav0
	 nctI/in+ikGkP0rhVF1ilcW7Fy50LeaIBKH9fhkNhL6i8hxqJgt4gu8tlHiNJOtIZoB9g
	 gh7nPIKl4TI9ugQcWK7pMP4g5dazhrHugrFCrLF6lG3aexkQ85WqO9aCpA79vS6smcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
	b=kWzvUscReAwJYqPmmIjz2gBK34veK/EUIba1AJwQq75MmRObCIrKjzp0kZU0R1oE1+no
	 B5nxj0ps4aVJfEf5YsCzexm0HI0ZaVG/13PIhzqJoSeQ5VISDARJgy7kcXvu+gVXXsqi8
	 FEwwVcg0hv2kQydSCVbZEvwSFmJRawK/v3KvihgTz8X2gNXhHz7DyY30+dzeL3i5p7LaY
	 s9gg71J9nmKSzxhyK7PkfHdqMB/NG2B//GMu0aDFv+ysel4x3JXX3ElRTPbSyBJqwiCGU
	 iY6HMnbWyGz9y4Lg1wKrVlU8ajQMWWQnMEX2ubd4NXmXDBZhiw0vNrRkisAEcWoRH2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o/PBRkAz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cSf7Ti/G";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959D6606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o/PBRkAz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSf7Ti/G
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFopSW2893185
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:16:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=; b=o/PBRkAzmKD072cG
	XY8C9k9tl2npKtWAv5rLrLULM31og4qR8NQi9BZ5ECzy2E0KBNVklQ+llLG2CuDI
	JGd+7nCo15kDIftpkCejZxfbcOXUxSFpU55o2YgFY1Gh3pIUZ+R5Qs/dppFFCKwb
	C3FxBndhYHpuAmf9BLcE+178RGineG6/Y0oe/Q5ZVCpJmmKmk1SPTUwlOoN8k+MJ
	kONlTh8m0caRgvpCP4b2plk1T5KC9Jw3OXSYBlJ+4EM4aXo/Wqejc4kKxrXE58+6
	1Hy7TsKiGfvpGeKEZx5arFQHIZhilIQifM5NUhz7L58UknTr76JnD1moWgmNxVkm
	6nNdRg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crsn8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:16:52 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so1400817b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441412; x=1798046212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
        b=cSf7Ti/GaV9cPK6aztmeWXPrOkmHYMxrBSxoXEeexqy8t9+R5WwJeDgcHT82/9+MCH
         JlOORjxgq9sdKelo68Bk5le0K/pC+ZwrSWRqFEFtClJtOBZxmTg/lr2BztQCd+F6lNMk
         MdvjiTTLdN/DyKlCXxagpXsef8Vv7ky43wjUz91OIteNvBSKqfhzguBY1vGeqewYipjS
         bWrw9SZB73cSRH/7uw/hg2nxB68eUaWxlOjagzdFlhRVdDpkhLXYZS8s0kmoyw2YR71e
         7Kkzb7aI0C+c0fmJAu25BMH5ayxXFOsZ8B187GsIFFe1W9DRRo0tq0uXkoyANmrmbR4K
         iPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441412; x=1798046212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
        b=ArQ72k2SL/3bjcEB/qKqnwR3e953UphMSNAxh/K0nXt7Jx5omUYjUrVzwuhN3um0wy
         IkvTcALh6ZSLfL0qxOsPfqOA6t3YO3st/ZIMfbk47mCfVCVwcABH8tjnzbQ8dx7dAHmT
         595ZtbJuDZG1mELsQmgJN7sz6ZIDK7eK8/wopG+kRfm8FJEBuTrrLiKQ1jEuwsbphS1m
         TxlfBf8IqSD+m6XA8dzrk6+ZWw7DClnuTCrgm9pf2+vxWJrLdNgxUn3RU5me27b0yZQu
         sxPnfUVU+83jn+PkiwaXkruyYva0LgVoK8bVbzjFysx67Sz3g1kNzZ1eTmdWvLqVRHjC
         fKYQ==
X-Forwarded-Encrypted: i=1; AL+hErEcsGhnC9OdkTGHCRUQkReIikqok5tuPp7+jw4/VPUEr3fsSAi4XbcNNUMPzTjc2oUUx8LNZPTEp1Fk1oBw@vger.kernel.org
X-Gm-Message-State: AB4q+uGnln9rdmoB7rNR4jDsPjKUK55bs2EEVUJ3aFY8/9c9dpRZ0KrV
	a/0pVcLMerO0iix6/4Ii/0DqwjE3InmBfUDcZjVgCrmo40+2FJ3Tnvex+UZlOx4aHu/qPGPeEmd
	SwrsHgB2zGNBFA54hxHf2bFOB5zlHWDfq7wpSDnGB5CXK1D98kocQdsf4oxQEmddDnOzn
X-Gm-Gg: AZFdTZd0bpUOXd+dMRoCU6XZG3XN/qJ6cNYmLZgfz3Qm5SEHbM3t3VyU1FtC+gKDYdj
	rpJZQk5NYpKEm1eWKy8cIZXiOoxRM3cSYBInZvYsOYGQB5nq1RJWi4b7dvDi3/i5Q9vEPPzNnQK
	tGReEcq+jQx0a7UHVOplVz/dGimhy43GSqy44T0yGwUh8fJ4c1K00+mUX5IeU5quIL8cF3pofvK
	aD03HDs6KycOwtfdTpxM2tgY6D0Tx6m2eqwAUuVEntznP3VoKfsH95ilZLgtDryqmUoE++3nzXX
	er+ZvrXYIShO+PBcZtKI2rVJd4dWm5L664VcO1204oH2c5gSYGsXD+H2ElcFt5d8CugzCPfHdlR
	mS1TtxBsIYq4zQzJUpZpJemKYN8NlitFBm2lmmhbvV81uh0lV/7w15qVGpHSQDJCFgPv5XHdPYu
	lJ/4RiHuL7mScEKWDKcw==
X-Received: by 2002:a17:90b:39cf:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b94604b302mr2688929a91.50.1797441412144;
        Wed, 16 Dec 2026 09:16:52 -0800 (PST)
X-Received: by 2002:a17:90b:39cf:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b94604b302mr2688895a91.50.1797441411627;
        Wed, 16 Dec 2026 09:16:51 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:51 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:10 +0530
Subject: [PATCH v4 2/7] soc: qcom: ice: Wait for HWKM BIST to complete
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-2-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22c784 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JtEK2LMLIELB5vQj_oIA:9
 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX4wBLxd6qoMOY
 LL6NZHPrNTO9xQuCI5nAgsCr7w7WA1LSsigAuWHhL+XXQSWjwej15COlhRKuoh+jZmrX4KorDHz
 KUdD6nmP2GcyOdtWlwwuGsBrN40Q2TU=
X-Proofpoint-ORIG-GUID: PfAgdaP8v6tixiHtuRuNWzpWICmNmnFd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXwTdaXL1dxLqF
 8mSVdinFtwI5Rraug3ez2juRhCTRZD9XxoGEI4zfpHqTCfxV44sHoYm/VPyaoJ/4CY0YdB9IHq1
 CL4rc+aPt1Gs/GTN+BQZlToLYrM1aMORCuuTqiig5rpAEgNsbvMkvuJqYL76dU5DHsORRzJ1dDI
 i0HTGol/InH3WvHdyHcXEGGWnXh6KhkzVcVn91c7lFBCjVcwyxmOUzhOUQb2cuNZysSow0qgoTQ
 s3enGSx7wGsQHrMa4gCZ9LgE/YWoSIQbIXZSnjfabgq/VUCQjIw+UW71XX1moZklZHjgw+sZ8T9
 jc0LmFaBzmAj5VZh+7HNSFTMs2+pLnamKGyTvVyNmzqpuecpgJYMQuEBJnTu30bU6nohpNR9jGj
 S2oeT0Gs6itG5/nT/AaOWC5TS51IhW6Mq+bwSMWaErNLKHpJ24sGQMYjjeuOudmJmDEopSOCJ4o
 qGmxu2VMaYkAJRqHWZw==
X-Proofpoint-GUID: PfAgdaP8v6tixiHtuRuNWzpWICmNmnFd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160068

qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
checks the HWKM BIST status only once. The HWKM BIST may still be in
progress at that point, causing a spurious "HWKM self-test error"
message.

Use readl_poll_timeout() to wait for the expected HWKM completion status
before reporting a self-test error.

Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 65114fd76f77..50211e428a0b 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -229,6 +229,7 @@ static void qcom_ice_optimization_enable(struct qcom_ice *ice)
  */
 static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 {
+	u32 hwkm_status;
 	u32 regval;
 	int err;
 
@@ -240,19 +241,24 @@ static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 		return err;
 	}
 
-	if (ice->use_hwkm &&
-	    qcom_ice_readl(ice, QCOM_ICE_REG_HWKM_TZ_KM_STATUS) !=
-	    (QCOM_ICE_HWKM_KT_CLEAR_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
-	     QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
-	     QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version))) {
-		dev_err(ice->dev, "HWKM self-test error!\n");
+	if (!ice->use_hwkm)
+		return 0;
+
+	hwkm_status = QCOM_ICE_HWKM_KT_CLEAR_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
+		      QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
+		      QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version);
+	err = readl_poll_timeout(ice->base + QCOM_ICE_REG_HWKM_TZ_KM_STATUS,
+				 regval, regval == hwkm_status, 50, 5000);
+	if (err) {
+		dev_err(ice->dev, "HWKM self-test error, status=0x%x\n", regval);
 		/*
 		 * Too late to revoke use_hwkm here, as it was already
 		 * propagated up the stack into the crypto capabilities.
 		 */
 	}
+
 	return 0;
 }
 

-- 
2.34.1

