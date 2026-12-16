Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441422;
	b=c25YALwhEWd0ZSQ0vU7YagEYW/WQaNuGRxLyQAfL/1zieOsAXPPZQjMX0BEdz1ypjaUI
	 iBJGfOkeWg+1BBTIo8rNJYKKdsoYwo+0FWvYrt6+3nmjcNfOc11ibKK3k9/Ov4mYQy69v
	 s8WKj0tMMh6r8z88LPS7ts/998VUUItyKXofH5ELi83Zc8H10TtwmGAo/APy90//B3/aG
	 N8dWT9w+LzkxhSP9hhu6h3gz44He3MGOLqwZl+atNpUIw3+PkjTJtn+oJU4NCXiaWO631
	 +xJ7ts+1O1DVKloJoVB5rXCiajnqo6YCDB/YC1L9JojHK0AQuFj/fvw81MDr4nVfwlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
	b=MMOy+becRzgwCHHxz6iB8aaoWKFHZugDfP+7EGBes/O0/nc6oZY75L7NBCMafDZkuzk3
	 +CAKQOgdyQRGGafPy0opA8hz7pfVYO0XgW1wXCqTjaLpElbAroVNarCjN3TtiHgFLs1eK
	 73A+gF1+DyXD+P3umhSrCs2tO04MtvPbyhPu+oMfvXcZ22ONfc2vdxLWnruWLQ4l85zyf
	 Vbx88pxzgLhn7dn1pwAMj2Gs/aoyznUliF9cWPPpXk9411DsLZYE2yc6UlHlHwzzCdsRB
	 d6BVoahE7AR6IIwydW9CHLjTONUBUDw9rYoTbPXLABVY82Y+PSVBHltN0rFHkmYTn0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D160C606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D160C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpOVY831942
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=; b=hwAT3ZhF8t/buNdR
	QP6SCT5S6vpR7LOuVRKjt10V/T0Z1a7ewNxqWc4IMwYJKIYckC9YCaI+SKHj0ljn
	gwLX9XgoK+UqPZ3gC3RWhjT898KZS4jNLQ/KzqQ9jCD6gEYyZVGAsfQj+s2Hgu03
	PptmTKWAjFyVYRAyiOyKJMB7euyKToWLu0pPQggSqiT2Mg41G83H6KglLGHzCB7P
	sunwzuAPZslj9ppFAXd9/N8TKXUXNDGpT82QB0ZlPg+WQPP4imMwXIbSGO8TRcMy
	/rHUt2h2902aizqt7kmcTdItGEzL5qx2PtvBoU4aCNHzcQQ6KhzYXqllZEuLcZwU
	A42u0w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hxau-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2066239a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441419; x=1798046219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=fxso0ljKeGcdMn0GeWb+FDoMYTFCOfXYyArRtCgns+t/+zngxJKB768AMhcl9f+Lc7
         UGIbPeDtrsOyAoecVfS79laICSIoqnddfh6QRSVbG8CuRKCpOQCEzmss1GoMGybAg3vB
         vWmgsVmGxnrVcv4LVrcoowcI7zaeqkffGqI9rHeNLqtmSSWGa0SboBW6lPlJErnQMpmp
         +ssz4d0U8Pk4MYiA4+oh3xaA8eT7Kf9gQSF+ZfcvC0bzumTu6E5fdCBc2BtUdbk4sRVo
         6QN/4GlQAbCGQsJfxOzFWgX1gI/B9ZEketMHmvk/FDoMTr8Pdu075wL1NmuRYjWZdFqm
         QZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441419; x=1798046219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=gPMMyBm0OzTPPVkp89fFEF9GBEMfc1pIB2R2x0v3YfQzKEonyRKvkc8LB2Y1vsHL0K
         ouD8fA8irrvQH0WuIDm1Lz/XJDc4lkIjh0aAMW0P+ntJbSqevJdha5S3qss/uBcNd4sM
         kNrCfuKWKBnTENOYaNN8KE/DR3lghrrVy5MLLhkgJZcA9FLNtPL8AYvKivMU4EBXs5gN
         S0OYXgR5iCCdOedP/WfFAsl26cXQL+f7u7ehdY2/FpT2Yv/VNWm+eCQCRb/dNMfidWYj
         VZeVd0uOsukNsXZ9xjdKQ1rGRHSR9GBZiG5wgBc9HgpiEM00JM9AGFXfRs1camOylD8S
         ZqUA==
X-Forwarded-Encrypted: i=1; AL+hErF1isWmAUc45BXQcwQEPd6LvgEZtjnYRzyR9iwNnsP+sKJ55dK2kkqNgjvg4+IHJsfVGxvtUTpNru3LfNvA@vger.kernel.org
X-Gm-Message-State: AB4q+uGpJyn7ytuXEIN2mALex6bflqLcHa9V2b+M1vNCVMTc1/lpBM3W
	FZPTLKHbaf4G/usQWksLQyf4Ti7kZTdRD78UZt3MA99X5pqirLnZ6vAmp5h409sH0E3bCgq61d8
	TrsluH+GkrIPfo2jFYbjcR2BNF250onHA8yTQNcBC0nGop8zEesoFSH3Th96wny//wMpY
X-Gm-Gg: AZFdTZcr8M4wJHSjXnYuQw5FCgQl0WJoTrGjN03VBptVmR8PAQnhsB8oA8hFgI0lPu+
	OmMWx8BC/R+C+4zio33LksdaiVnphNQAwKHJE5ZfUsFrVzwNq3ic9dMgACnurARJSjDPXwSZpl+
	W3O+X1PvaFR/smuuprQtGNguuVKVnq0AWr245QYFqLDlNz1G0x3+Pq8Z71sUh5jmu10pGsL73mq
	7QGyaCU+E7LYuwezK5QEsaT8G59djEx4OR44Ftit00UMMim7MwaTsKlBvka+CLO4FfK+ctXcGV9
	elAaNmazGXmMqVf3fDSTYVPmH5Z9xD7z8tMhL/DNs41rFDX/1UN5fPNrc1RXf6gTpigRyMPbYBP
	vCNpSc3yv71lBltn/dhbXG9C/7hVyCvYxIAq6/VtHTdX2c1yeCOVrnXJwGxPUNf9Azsicuj2mLQ
	0tSRr3aeC5oFLU8Dh18A==
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730352a91.5.1797441419220;
        Wed, 16 Dec 2026 09:16:59 -0800 (PST)
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730331a91.5.1797441418691;
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:11 +0530
Subject: [PATCH v4 3/7] soc: qcom: ice: Fix error path on resume failures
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-3-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: lR_SdMykdxxQgsLsoffqtC7lUHVFIJ6t
X-Proofpoint-GUID: lR_SdMykdxxQgsLsoffqtC7lUHVFIJ6t
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22c78c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XPUVvQuQpbHyghfjq9QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX1T4Pi+KkczdT
 0t1mXeOZ5L5HhJXK0qpMV/xx6Yt0bP1ZIklb1MevewBcCVWR6NgKbTnUZ2pjJDo2aQV+kQXkhvf
 2qWb7CzXjFhmVAnQ6rw8gYqF6lgrKss=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX9d2LZtCI+ANJ
 xC65Dp3ydrvc4Yrrfx7ERUl5xfUquyqxthykSvGg41HIsbF6MY7StH6cHuuBBt2ctM3aA93l4dC
 5UxEQlujEtLHh0yqDGFtizhO/vm7YbcppfMG8puqnGj4AH1BCUxy9uTvWGLVwfGAZMYGUwyhMca
 9LCztAxIYjoU2cjMIpoXkuizAjGz3WaOQr4G8d2Qcw/cE9NlNSXsFyQfxCxRztdhRnRssKWPSlE
 c1+zCqmCZme+rsgeThB8VEBnwPjgymJM4wD+/W97LRLE9dbfu1GT44t9K07/4n+sHB1qcqcgSY+
 jYZGE/svXDLkezeLjKLQBWKtiRJJChCf9rjU0d0yG7OO8JCXnGtoD6K1ZfT1NaRwHfSDcCbpOF7
 ATRDoS15xQsVnDET3GeRN6BDCMrtoUHN4hHkosQncf11AuWJ9B7MMJgvBLTL8OQW6NJGSgZgN/B
 +rDJhPipkOgLZ/O6V/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

The ICE clocks are enabled before initializing HWKM and waiting for the
BIST status during ICE resume. If waiting for the BIST status fails, the
error is propagated directly while leaving the clocks on and
hwkm_init_complete flag enabled.

As a fix, disable ICE clocks and clear hwkm_init_complete before
returning error to the consumer.

Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicated driver")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 50211e428a0b..d2e1dd88219c 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -334,7 +334,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);
-	return qcom_ice_wait_bist_status(ice);
+
+	err = qcom_ice_wait_bist_status(ice);
+	if (err) {
+		ice->hwkm_init_complete = false;
+		clk_disable_unprepare(ice->iface_clk);
+		clk_disable_unprepare(ice->core_clk);
+	}
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

-- 
2.34.1

