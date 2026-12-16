Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441428;
	b=N6N48BVBnwCHAB8M2O+UVknRvLDPKQwHkYZtZsfnXM+6KNorvYiXO820G1z1qtAnQH6D
	 GilApfrXjg0VkIE4eZh5Uct2m5xYMFrpfbs1kzby8ZvIG5XcYKjTj2GvuqNRPqTHZyAGF
	 3nR2ow8gcKy1uA8eZR9hifXMIqhSIKPJriszbUJrdKk2JeFL4wLJt1LyZkCYCi+4jnn7g
	 KuzEFShPtBBdWdjO7KtDfrZvPIq0qOYc06e+5wcngjaw2M9k7EsIFfaocI1K6VdiK8xvC
	 oqAmnq1h5lD8l4VCBlZ0QjEpw2CgEBuUKoDjV1LYT+3p3sAf3yEbV8OeO/Qb4FHvI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441428;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
	b=RUSY2nA4f9ggD5vfxoQYpyeyXx/2QSSmXaoppjcAPhJrbmN/Fc7GfbjlonW7CG6wWxlL
	 M2t6oc8mnRzK3j28kSYC/Z/i8clge+oo+jcncYosfp7ADH3SbONldtZQ9Ge+w5jvwbigR
	 PnXuqny91p01eqxuHhrH5kspjjGGD/XmHhhyWnLGkS8HIwY3Ct1LDwwdV0d2kBgRaaqlx
	 fJlCOW5nUxQ1ZVfcHAka/idT7bURMhZ1a82RD3xVZ/Frm6SgB7DZ26kNth5zHk639leyw
	 bmEFtnzUBRJuJdbDH1trPXYeLl/PIfqcaWnsIArocTHQksgKLGrp19Ea+hFzbRpTIeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1sgvw5J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FF1606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61FF1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1sgvw5J
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpPRe831956
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=; b=Ix95rwiPjDrCgpTh
	b5aowUQAgeOU7LJPToIc8MHNHtQsKXQbOys3i69yYqiAaQiumhPJ1GKQqAYDtw1o
	ukH2TNZO9S6eCE7RUVbg8fE3I8E5g+5z5m2kUeHnPzLyGHRMJhVNyAyqP0XQlXWG
	h3ZssFlmNZvz9BdFB/X0nQThpVt4lAp285NLViZR+GU/N5W76xa5Yg1GsmMUfjU5
	8fKuPfZNAg/eKdGgh0Quc465TfWb+Kt+wBARW0fGt1vynPB/Wtsr7/2ZAiSytcjN
	eXyMQqQM2POzQ46Ikzft44LLkMsbzaNyqJi1SBEYjCocX4bXOvRRBR9UoTba1mc2
	A1mjVQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hxbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2935239a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441426; x=1798046226; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=U1sgvw5J24Jq78kih4F/DlXzoV1IjimUWShSu2WpsQAmL7kbSZQdlIQz1+qU/mzktm
         5Zv96Q/kVtFHJ+fugGvfYub1EbbNWc6OOvVRWMuVnJ7ojbFdoP1BmEfcXM8sv1BDyRdj
         LnQqwcWvFiVGBr3EM3Am+pvlFh20+iKGeEu8qJ01ouD54ZC/JW8ELgpLm4GWr6IU8NMT
         RtM242yet/4hEzVl32do5M6dy29ZNW/LhKaOlsbRTgWfdynxi3ExPFuGJ0uQv3kXMVPn
         8phDlAmnuckyHqWROPWupmNdv04oHK5YwvKtW1+6gK9VWD6nHuDvWQ1FJHJs+CjHwRw7
         wE0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441426; x=1798046226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=0NigzjzJXOHVK9w20D10fQCXT2WGH3xdB5jQPDc+SRTphTKPOfKPIbwpjnsXjw8tft
         S7A31FuP/2lu8YW/XVk5hSJp4dh05+mZcT5/GZlJDhE66NN9MAP+0lAmxdeXrl40B6Xz
         wCeNjjNZUToRv+z9WBRKYPoojr4CRAkW2HJslVah5ZmZCNoMN5b3VA0EkobxKlk65S3U
         aNNts49cXun4HjBgY3K3bjqSh2yyWiTI+9x62xgPQs11ovO8K/pAAVZj4NNT+hkPzUlv
         A9Z+hqT5DDinf7RpWDrqNR1jI2D64TydZ3tP8z+ijFkKMVKTYoftcm6wwhp/5/p/JbZj
         nqrg==
X-Forwarded-Encrypted: i=1; AL+hErEqP2PiG6oUY2INGFBwk8O0+3ycbA/VqIwnYTdWnDKWjdD/Oqi1ClVWvJAr05Mfx5rUfMIJLAvbCJOkTVwf@vger.kernel.org
X-Gm-Message-State: AB4q+uEFHXOFZ1bXiBWHdBjnoYcrHuReWcw7BGTAkYWyBzcC83Jnaeup
	3ncMpSiFXzsTDhAoAmqhjAI51Pr6FBMYElTTLNy2AzPfhIPWQWlIrQk0Xe0k+NJuHnMpseUCrcp
	SKJU+BIEq9TJBYqJIUNc94cMwaM8t5ECFFRiYhPUGKdZO2Wu48fZy4LG9fRtjy9r/fVim
X-Gm-Gg: AZFdTZegqj8IHHr7K0KxGiAMETd6G2zvBc78Y1ZOCEXMGRTwmgGkcgAY+vLTGVlbJHA
	JKgcrjR7Rdcvg5Dp2nKGxXAB+f/M4gIxFYKNb8V1U12y0wnxjOG50sS3aPMqtUlBU3SkPXr6W5U
	1Ea07ehZkGzdMCuc5V1iWXwWnoq2urDyKlN1J7eEQv87idLFFReA0NzWRCjByCxnjerPIZURsSk
	7NvCku9pB3ruVaiLJItTVNB0Ff+gi3w+e0jyHneQWV3N1tfaKF2uv5cdIRnb6gJ6nqIs/pJpcVe
	rsZfEa3XMGkZrr+bL/zOtYh+f4L7KCWPo/+BCRWARhkS9vxrkijxjFfIHkuOjz0o73IiE8isXRQ
	J+dUMx/IAAMcR371t/+BVYAuxmg1HzieIl/Jnx+yBSxrD/lyVmTrOeo4zB5zPQFfs4MS+UfjHn+
	m5QmJMyVjmkDoTywB7GA==
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2779776a91.45.1797441426334;
        Wed, 16 Dec 2026 09:17:06 -0800 (PST)
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2779740a91.45.1797441425745;
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:12 +0530
Subject: [PATCH v4 4/7] mmc: sdhci-msm: Unwind resources when ICE resume
 fails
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-4-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: z3xRtDZZBgTYrR01FmhSBpd4MtHEH4Uz
X-Proofpoint-GUID: z3xRtDZZBgTYrR01FmhSBpd4MtHEH4Uz
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22c793 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YQgLZjDbzEmy5HfURNkA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXwcVS3p/h74TM
 CdUFGpS77fp3NJEqaLkS7iL9XkJMKHqsk489Se1+idDDsuc7fHdsRf/KG6Y+aiBhBpLr7UpiS6l
 56tHZS/SPEm5sk9wT+DXoYotsU4eoX8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX8eSvGgthhCZS
 4fL6ovro0L3r85XJAp/FL4y7vz+xY1TzjEb+dWMu23ikvX2MJFA17llAa0p6ousRTm/HhLp4vwC
 G2eExrWqQ/hUbloHh4RkqcUwRUk6sWUfch20P2y5M8maY9cHMMFvH7p+z0luGpWvHUfVPBMBUOD
 9ljg1q3igDkbeyFN79rW9tqMXVx+27QC5vTfal8Aw5pP71EM3Awp9WvQmLRW9uviO0HtGQX71eI
 8D71Yxq3bT5F5ETQkjUiUDvlE9aznJZy7/4lXqcEga4UQ3fLMLme09pvoulXrEHZiCHXLfzDST/
 Qu3NGTQnu7Y6CXFvE5VaBimulH25AZ6+/6QT2Devy5V11e6IIDFpy8E7EEKvEuu4DmgRfW4taPV
 H2i/bSDbxIjrkJyOzIaaSva58xtuPpBIQiLz5E6vESjIuu8Ll51TCqPRUv9RT9aK7qzyNW52CQT
 ia3QWdyzYagTztEw21g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

sdhci-msm runtime resume enables the bulk clocks and increase clocks
performance vote before resuming ICE. If ICE resume fails, the callback
returns with both resources held while the controller remains runtime
suspended.

Drop the performance vote and disable the bulk clocks on this error path
so that a failed resume does not retain clocks or performance votes.

Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..2ad9212c6125 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -2978,19 +2978,26 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 	if (msm_host->restore_dll_config && msm_host->clk_rate) {
 		ret = sdhci_msm_restore_sdr_dll_config(host);
 		if (ret)
-			return ret;
+			goto disable_clks;
 	}
 
 	dev_pm_opp_set_rate(dev, msm_host->clk_rate);
 
 	ret = sdhci_msm_ice_resume(msm_host);
 	if (ret)
-		return ret;
+		goto disable_opp;
 
 	spin_lock_irqsave(&host->lock, flags);
 	host->runtime_suspended = false;
 	spin_unlock_irqrestore(&host->lock, flags);
 
+	return 0;
+
+disable_opp:
+	dev_pm_opp_set_rate(dev, 0);
+disable_clks:
+	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
+				   msm_host->bulk_clks);
 	return ret;
 }
 

-- 
2.34.1

