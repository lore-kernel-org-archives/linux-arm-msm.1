Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247964;
	b=hZiZB+p7BClRrxn+2FZWlgxkV1Aofk84OlLvaVPDyVEKTbXTW8IJ2SFagbR2itGLS3bd
	 gmck3xdeFGG5zumnNt/rCBvj5j51LDYakznhKZ3nfZuek8d89IsJH5+FpoxmZzD68yjfq
	 ciRHoBaeN//rIiyBx6pTKr96krZ7Y2cB0mb2gaDm8vXw/BqyuN9cLaTRglE6XuoNVuMgw
	 x02J5Z+1XFccbMOYK62MQzc1WTzInIftDNrBjW2LPIJV3EUST11UbJNUKLEcHSAmPD+z3
	 dT7tOWxIuGhEQY1li7HDSqTDn2X7WMiQTyKVCXq1F1/49fiIxwGRWzW/6aEkkxrJrtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cwRVBRsC981e8Y7DFf0ZzJ/lMHZ9k92CWhDyCdJAe/k=;
	b=TXThkJsC196/uQplIwPVfdVYwewqpMaVH3/OIunYWjsjhXXygxQNlp5jeL9fJ0jiWhwA
	 QQ9dnffPuHHrHiyM/hjy8diuDgPj8d9nt0CN9c548pQbeN+xOnFKFH7WAac5E2ypj2dSF
	 3JH8KPf268mIkA2cdFdV85d2zbpLGiNPr5veHJpw3VgBo5e+TNu2duyl4vvPjKJ68zpou
	 DJkJDFYRLFmtBUPZXAmUjBzx37IPZo24R/FidLXO65CWtF/IDkdDE4/0grgOuus7PHRSH
	 0A9fzlnl0jh8KPKFpC4JuaaXiDO+np5IsVFN4hcAMdzMTxD/4gMhj4k5RL3PD75I9Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYviQqCI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fhp/eqEp";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9115606A69F
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9115606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYviQqCI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fhp/eqEp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHlsa3345591
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cwRVBRsC981e8Y7DFf0ZzJ/lMHZ9k92CWhDyCdJAe/k=; b=pYviQqCILYJiVwP9
	lEzcAxc41c6RrvVa2Ic9LB9QjJ7ZyGYaLT/8SubRYU7kHxpDKrj6mLqnj5E0Tjtt
	szeSYOmYBzvVANn66UY1QrCUYXBAwKXACa3dMM4SEPtJfj4z1JDKGsB+bZJvYTgc
	N5f1fX5m1el+h8uHxJWhJlyayjCvEPOYjLQoT0SH9kVLbJE65ptTIHuARdn8+T80
	SWruaVjYKPRCq3YTk+VOJrfgPz1z1Vch5vSjET4FqPvzppufKkfErxcVeetxkOls
	3ubzNCPT43PAKhUB9ZtCvUmVd/0fk01At94sEzqvrmG2OxL3sEfblA43VZbeQ6NH
	cKU+pQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr4p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:32:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso2191371a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247958; x=1797852758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwRVBRsC981e8Y7DFf0ZzJ/lMHZ9k92CWhDyCdJAe/k=;
        b=fhp/eqEpkS5N3fqjq05c+FUp3+bObtUXbXKedMLStWyTHEwUFhPi0DIVAF4K0tQo9L
         HfZZm7dm/6EY0urfS+wo34TUNSU28bM7fdhB0jdq7CD304zywPlWze9PCsaZofnrjaIW
         osRg2kqNaMdAt1ZgG/9f1gdOp2SZDRfk+GgJtfw9StUY/7CtOXoGWla642xt8lJd+1Yx
         FE+tu31LexNhwhxxmpRnrFjjwz+AzxWXF39l4Gb7We0s3ggFjrwIckV+vPazDwM4ii+A
         MPQt/ynhbPEnHGih+85SB7jWfTgbACIt/pdFtMltIIxYfau1vgJDgjw6hE7p+2474bTD
         jmsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247958; x=1797852758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwRVBRsC981e8Y7DFf0ZzJ/lMHZ9k92CWhDyCdJAe/k=;
        b=R+R/DOFA4KJRmxvTD5enl8kmgvCrj3DMhiJPnt+Cul67MU0BsAPjJwE30b3rhM5Qwz
         oXcHYMW9Anxwu4lxxvJNOd765cpBaPiLpxiz+N+44mrya6v7zxoGByOwADwD0IKPm6Xh
         US4iBJAjyORKmBZjYZMo37ilWcjCE4wFXtMEj4sY43UdOimgqlPkdqNZoGluVv6mpAoF
         SpM1Y0EQkurK9h+Ld2iJAwIFApK5y4vnKdF6Ll4S/nDALEFARPqdX2LZnemACOqAhWys
         Xyebm1Qg423gLEK7DbRnzYeDLFgskR6XStVby6dBLcAYBFCG2HEyZh8iJImjGOW4zJcp
         knpw==
X-Forwarded-Encrypted: i=1; AL+hErH2LLwa0kzVU5OMI8s5iLolfrrVT4BzLJ6FdXdCyTz9azzWMoX4P1o6JhdTJBOKynaduqyWvliB0cPPXjCG@vger.kernel.org
X-Gm-Message-State: AB4q+uFOxMMx1JAxSswkOm0wrOtDqqq7tPVlm32Cr0iig8Ko0ncLnpxN
	dufG4uoPgS3KPC4usMITUFu0pL5/WqBQ06wzVGBsYaksiTTldkOtmEifY5Y91HAoZhNH5cVaGDp
	NdBEgi6OCsfJ+bEr7nt7H70t/0EXwTIpmeRozWy2mVd8mHKJRNB6ZWUnQZokPAU9dpe4a
X-Gm-Gg: AZFdTZeI0sqiE2nTWWETlJ94mB1uFfYyxp4M0N1ARUU37U8lPkuR2AwMmX+meyWVlY2
	ESYqab8LkhTAYH+OCMs551wR09o7BsrHUq8IDNEJ7uuBGY4soGsnFVZMcYZk3qzjejMIzQAhJxS
	5ti2cs58qyiePo9amgRcaOpqkGAbjZpnr45H9jAfSJwOj3SvAsVU9mF1j5/Nq1Wxoo+Q//8ZtkK
	CVoME2nKNkFaZzgr2B47kHfUOLcHtIPP7ax1+12TARK05FOOAs5hm13rN0ZwStMLGxz543AXJMM
	pOo7VahdodtTn4Je1+YmhLEDEW2gEk94oc2R3kxsTtLGLofNNx2UXPHbhM66nHzF0MOZ7woHZjg
	2WtlZZkLT6LIsA5vwwYgd0WRdOUa+YMwhF+5Kvam8bR7uGvJKb8vm5IWmDmpa3Klzf26jOIq4ej
	Nn19PsCLiWPLRX
X-Received: by 2002:a17:90b:2e83:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8e0696f68mr4812975a91.25.1797247958399;
        Mon, 14 Dec 2026 03:32:38 -0800 (PST)
X-Received: by 2002:a17:90b:2e83:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8e0696f68mr4812952a91.25.1797247957929;
        Mon, 14 Dec 2026 03:32:37 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm5946495a91.4.2026.12.14.03.32.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:37 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:02:13 +0530
Subject: [PATCH 4/4] soundwire: qcom: exit clock-stop after link
 reinitialisation on resume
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
Message-Id: <20261214-sdw-ssr-recovery-final4-v1-v1-4-79dcb5b3d7dc@oss.qualcomm.com>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXySnlMKaXCwak
 5Bd0PY8f1Ibt0rpP+RNGiGG3b8O9IuctfmrFUc8Y6/PNE87cNxuqKX5BZ91VbIgaUe/PeoS6wBC
 d7jF4cXck85PVOnOt68Zo85cF0a9Oq9NrH4IYU+aMQ9p/1M3sSETQX65rHEc01Ddw3G1FBIOKxc
 6HHuMmcW8M8KgEOe+F9RlBFUNqRk/QUvuoEYMnLhjdnK1o5cjyZmtVnMim70VceXu8dI71ca/zy
 X1Qz6x3EetO3/W/UFrclAhSCsqb39hh27V9hcDymVLBhe/0+WB3WU7U1vGqnGubaHEmos292WVu
 pPqZ5HBavMVxpj0NjK/U1PL5412fBFI2YKfGbcEPN1DPbW/3FzPE84CQJCj78/npsSnhzcf7NGu
 5bZ1IUUeDMCbVAYy3W4A13lGanZ183grY7iwwTqKvyY82rAnNtk52i71T0jza7xa1jYStCJOF1w
 BT4RyvVB21CTqiBu55Q==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fd3d7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=9WkX-hSNzzOnaR9J_3wA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 0oznGv-K0-D8IjeuPTJ5YZQrwDANCuJ-
X-Proofpoint-ORIG-GUID: 0oznGv-K0-D8IjeuPTJ5YZQrwDANCuJ-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXx0PCYj1Ytjzz
 9eajkvaTIWHneqZbUcnUtlQF4u192litp3ygwB5uEoVE3Osr6JYE2lstcUBVtrRQTC+UTeg5D15
 e2MGODKZRgFArNrHOvevYmgh6CMcXYM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

swrm_runtime_resume() returns early after swrm_restart_link() on both
the frame-generator and command-FIFO recovery paths, before reaching
the sdw_bus_exit_clk_stop() call a few lines below. On controllers
that do support clock-stop (clock_stop_not_supported == false),
swrm_runtime_suspend() genuinely entered clock-stop before the
resume, so every attached peripheral is left with CLK_STP_PREP set
in SDW_SCP_SYSTEMCTRL.

swrm_restart_link() only resets and reprograms the controller side
(SW_RESET, frame-generator enable, FIFO reset); it performs no bus
transactions towards the peripherals. None of the DisCo properties
that would let the core take the simplified clock-stop-exit path
(mipi-sdw-simplified-clockstopprepare-sm-supported) are present on
the attached peripheral nodes, so sdw_bus_exit_clk_stop() takes the
full per-peripheral handshake: clear CLK_STP_PREP via
sdw_slave_clk_stop_prepare() and poll SDW_SCP_STAT via
sdw_bus_wait_for_clk_prep_deprep(). Skipping that handshake leaves
every peripheral's internal state out of sync with the bus even
though the controller itself now looks healthy.

Let both recovery branches fall through to the existing
sdw_bus_exit_clk_stop() call instead of returning early, so the
peripheral-side handshake always runs once the controller has been
brought back up.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 4ad3177667be..4ae29e8c077a 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2196,7 +2196,12 @@ static int swrm_runtime_resume(struct device *dev)
 			dev_err(ctrl->dev,
 				"link failed to connect, reinitialising\n");
 			swrm_restart_link(ctrl);
-			return 0;
+			/*
+			 * Fall through to sdw_bus_exit_clk_stop() below: reinitialising the
+			 * controller does not run the peripheral-side clock-stop-exit
+			 * handshake that every attached peripheral still needs after a real
+			 * clock-stop entry.
+			 */
 		}
 
 		/*
@@ -2208,7 +2213,10 @@ static int swrm_runtime_resume(struct device *dev)
 		if (!swrm_wait_for_wr_fifo_done(ctrl)) {
 			dev_err(ctrl->dev, "command fifo stuck, reinitialising\n");
 			swrm_restart_link(ctrl);
-			return 0;
+			/*
+			 * Same reason as above: reinitialising the controller doesn't run
+			 * that handshake either.
+			 */
 		}
 
 		ret = sdw_bus_exit_clk_stop(&ctrl->bus);

-- 
2.34.1

