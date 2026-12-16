Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441408;
	b=JUdNoSEmPdpO9C9eM83Z3Pp11i9tPE62sgoGiYeIE0jXRrW6Hci4B66DhrfeJ8Rhz8hF
	 YOGGdiGTPAj4mPJf/rcCiBx5Jbea/1IWUVwKe8bpfi3FeNB4rhn9dtLwqATck9ZIowt2T
	 K4JhJzoy4I3hVmucbULjDqTK1fJyiVNNRw8vuTwsJypIqBlrUBQRF0iA59zSXHfKne9um
	 cIjHKL2RtTW562d6S4Sqrns+ZvgxKYplEBCcZCiqmJ71gOV9mK7d+YEqC2snk5j5JJOGp
	 elZW1Q5bntCoTILHhmw7Ut97X4W0F9V/5Oan3vv8Ln5Qyhn1MmxzZPjyYNotE1KJlFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
	b=nGXzMgse4JVgRaV4vr/DXvyKmZSbabMahccVYTQZiERsJnUNxCONSUaGi+lUg3s3fW3c
	 2rIK+ZywLy1e5m2PP0tkuEfJ4MNUrX/r4tDtu6fMFmG7SpNKfU/92OYHqPf4QNNA6thhD
	 SbjH2EYkrn/DbzhYktpmVUYwgRAMVhHcqwEqMQmJ4mlQWq0x6hqM87jst5Mqcw43h/Hwi
	 I+JZjHWfGyPagH5YbRh9W3xvcUecBaGqi2vrKxDGIQ/W01/bfu6nEkFv3gsO2gclRAmWU
	 GeSRmOzX3FehYlt7zJ7gJH7TLO++RzHlISQLPstsS8Hj3SAa5zmygtYYxU/uiifZnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D797606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D797606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp5Al660688
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=; b=oUjmLQOKWg37+d1y
	8PMkMtlAAks/OoSpvjaQcntR8hD8rH9Q6mwKLS0hwVcq1vPl+V+jtUTlF2QXvyqV
	mVcSKPcVp9hgAG3krdDxq/p65e7s0G9mPvLKPS++RXrFXvDTcu+WY44X+ZkSsZTA
	VT4mwKZxY547ku597TlEiIbbBbWK7y7mpvnd0afDHdb8iAbsBPLJ7bfLXiLvQSOX
	XoOsHogTo6B6t50sEYfa+CjSopTPPpHAyRZpuub+pawZFAULiDqlx70cp33BLNgO
	m9UJ1GW2okYI7Xe7IqndWqeLOElhpt7YkoHPh/vkCxeN/r637QC9264rxG2n7s/3
	Pag0ew==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3uef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so2150711a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441405; x=1798046205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=I4YvdfDHSECjqpLWejH4B/Nb7QIIIK6zZZLucUTgbMzX9Yd02/iYTxn+zC3z/KNs41
         DDkrDRFGr04aELZmEcQQbnn3dTOoem2h75MbjLebZbqwjERGN0ULpwjT/n9X4CLcw73w
         +SWrV+g3jiP21cqageqWqB2DqE5zFGJTktxdS1cRWitkt6OOhKe5fK+vhqIhXxxfnrOU
         w854HNjRiyaFf2jMWMnyI4mR8sPtzKXmEc3IMdLoxGBWQQ2Aadce48oKpMUCApdigneN
         Wc1DaPO8+UhQbBpnNmMwOKszXepu/zBFp/whURIPCRVGP1dNfCwuLzyOFYgyW4fEqf+i
         Nagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441405; x=1798046205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=rqMxkgkjyFhLIrN4EHEgoPZnxtDlVNP2QbZbe1G7kRAYfokqd5XUhfE8nHsCxQ6C2q
         nd9H1InJ44wX73NtPDdVRi5npH4lM0nWj1P/EVHUA3b7Kpk7X+g3XpGJjZLVKHHphGpU
         fvE1gjVAY6t8WTmgpKwCXonEU7fajcTvtWFBfWnCi8C8FZx5HagP1XTqnuTVPvnmOwrU
         r38ERwG+9Io+JZFN2tQvzAcw/lfFZmw9Znx8zh4NG63twh/nkro/NsIE+qyheHdyYDQ/
         LkUXxz8OHLcABuLCdUoHfPub1bnVpfvfSxQQLo5Q3AC9/oeaxelpDcixw2tt1MmNdFpS
         bdPQ==
X-Forwarded-Encrypted: i=1; AL+hErFS7Mi7emdv+XaQXQ4o/MR5pAcMbTz9IYLhM5xkRV1086XxBsCnrtlx6UMoNAegTM1HvLooKZvhZeaYISBV@vger.kernel.org
X-Gm-Message-State: AB4q+uHlbxmuKCUtAqLvjlRmlciI4OitgSXKZD4ixX+ouy1f0e+rRlZS
	X3/PCDuERiu01EqC4wyc+SHLgGBmQYmjucHYLdIG2ywrQMmuR4Os+2QuTKedCBV1K4K8JVD0FOd
	M22lz57tHRweBvCdYfqwfzDFdKUr7EvUxJ7Elpd2A3Oo3LTO06ICSIavDKsy7gofjtPHG
X-Gm-Gg: AZFdTZe2+LpPiPdMHN7Y9oKKFZlEE0NyB4SjaspmvW3TK3g//P86TAo9IPOnvfTbtz5
	AaypeA+zwAZ+gpIp0Zo41nPclHME+WUsc5cPYL9hXpr+4dGB30Ksd2Ir6/vec752TE3Fith2XHg
	xojMGRjCpcrMXwX3qvxUOkX89GLRmgREe+olYlMMH/6AIUw0P+iJpbcWdXRQ6FfRWLpgpRQqDbU
	AIX07u/JqnvMsTf1TjcY64Ty90DCQpmwB4dVI5jh/ivPsJK0x+9xYFCZthHLK/1PhVWKRzhiQuH
	c6/DSIy1V685q0uGdhtlAI0KgqlP5CP1NpgKQ91fyOtZ06UXO4Yxw84zl+IYBMM8YKcb5C+StbN
	TIzmLf8MN6XMSeyHv3sg1p2+Ol16vsxY+0EZfxjoszsvc0Ulz0Jwo/71JgNCJbO40oIOab4IQW+
	2kKnB704EDDHUpazBs5g==
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609752a91.35.1797441405060;
        Wed, 16 Dec 2026 09:16:45 -0800 (PST)
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609737a91.35.1797441404522;
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:09 +0530
Subject: [PATCH v4 1/7] soc: qcom: ice: Fix clock unwind behaviour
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-1-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22c77e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ctY5mSvDS7tt1LxwiYMA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: ao1hFdILe2LGFWTlutaRXjppQQ-UZeq8
X-Proofpoint-GUID: ao1hFdILe2LGFWTlutaRXjppQQ-UZeq8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXxQHD4ipAIAoO
 rxgDtGPZniyrxptoHJEHblEnAcu6mp+K7NghKpbzuLdeSFKVyFfNNcyie4AwdQXBKyaiv6AosFX
 Ml6qLdC6ihNLetoMzIZfakYnjeHE3gI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX1fhGKb0HkOuk
 tmhk28bxEtmgLhfdZvMabsBjV+YOZieqc7DFansVlTcqwDYX5X81QcRQe3Dy+EIH/bTBRO82so0
 O3lGmiGOmdJJ2buJtpuuYj0JOjBo03ocdn8koye1JYDGie66Ez9se860GjBwoQTb87zmDzXzALv
 U/i/PjC2hON7ZyeM8UkDerM7xVvrJzT7ViCBXjU75r78PjJwPQuoksOw4pL9RMxAnTcLKRa5BGD
 D2+0qjnEkSmkoXovxWrCbsiSiRzj5XQ7hGIno8F5sNgtVfrhswWXrb1mhTUV71j83DA+eMCVMkr
 XbBElxIqeldGTEhDmA/SkFo3QmXXBZP2Tp9A0OM42rCjeEIeZpFt0oBqQKnYHQwQ9GdWLQrmWCY
 iulqpHjr86SXFI/q0ClCuIJy1v2nXlohiA/+dVaKsArJCDTBc9Ult/4DZRDXXZETgAYCA/sQ2An
 u/dh1mFEfOqa2HbzUkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

If enabling the optional "iface" clock fails after the "core" clock has
already been enabled, the core clock is left prepared and enabled which
is wrong.

Disable the core clock on the iface clock failure path to keep clock
prepare/enable count in balance.

Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index f9ac45505908..65114fd76f77 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -324,6 +324,7 @@ int qcom_ice_resume(struct qcom_ice *ice)
 	err = clk_prepare_enable(ice->iface_clk);
 	if (err) {
 		dev_err(dev, "Failed to enable iface clock: %d\n", err);
+		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);

-- 
2.34.1

