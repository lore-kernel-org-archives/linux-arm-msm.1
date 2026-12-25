Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216124;
	b=XzQdTXd5fouGE7zHiietfZ+fk8x4hz44FOuyR1nwrzf/TxRqZIYwD38/TtwJyochayK/
	 nztMD3wN1RwyVi4X1eICYIblzN7c1D/KZiTkZVSgRJ9Fr5AgZHzPE3jYq9MRvOnzcP7K6
	 +fs7iI2HCITsqnKWNQyZ0RTjI3zxUxo1qxYg2ssVapsUaVf5wxyOq+1vXzmw+fLZQvETx
	 JPuFdrTq1+8hQXQxciDnMpDSZfTCrMlLqroZ3pzBEJ91vRJJ4vfl1BKpCg2fAVYiS8JWD
	 UIyhNN+F+tchO74oJslsLWdlT5lsINMP08MTqzGocddb+MwRB4z/osIlbekLLDNkD6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
	b=fBEvrKi/xB+avRrU3Rbgb1aGbsxNRmQiIxcv/7gZbB0XLSCCvUuxyd9dctl+881i4ypD
	 sVcM1AyN7oJVBq6+btWSS90C7Uoi42EXn3QoHi0NNtKLk08haAk6Kkde/XyA2lMvu1aaI
	 C1QlqAvH0OUwVLIpDGz/Q8gDq3wOyJzH9OsSUFwPiwbIQ+zBPheigJqLl52Twny0hcyQr
	 8VTqf+FeM5+QGGXjfueaYdDS94aPcIS5A5IJOjrwCelwAVn1H1HhnzlSY/0QqG0BQ2xem
	 l4Nves/HNuxRroNvVZoBok9GdNGFpA6HPUR9fTBYKPFXCCEsGDCLFI31AQYSk+Ei6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XC5Nidjn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yf04rUC2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A1C606A33D
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A1C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XC5Nidjn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yf04rUC2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG10xc3018563
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=; b=XC5NidjnQM0JF2zn
	fjqDWabPGRN15xv6PkUEheZVC0yb2uwNP4lQzAu2ePyj8h9EisEdopaSZrC7mcLe
	mRY7YRHiycvFtpgpcgWVTLwdZw43V1OnT8HDxmDLaPl7+qr50tJu8p5cLqgLXXZz
	ZuZk7OYw0Ko/jec/VFp4xx4rru47m9lwlikVYwIsgeNcwFAWm9NiWtkEsE+Hov7d
	tNQ2P7KsISfYSY29f5+zTqT9y+1Po47djSXBMlYJ6tC/Z4VFZH6HR8hkfKc1enrP
	4j6a6Xby/WgTJ6mqzmHLorIsLtPPzZa43SnqJ6EoX6t3aQXq1MWIlwZPndAmsGnb
	bQbw+A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992tb13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c04a487203so7030450c88.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 08:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216121; x=1798820921; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
        b=Yf04rUC2w/FZTJcOjN6U8AmkkMQRi5Gz1G2u2RuBBnu1Aqq2iSgZHgbW5NCRR5vh9S
         p2KK2Ruze5w8zrcdzEm5NVTLp48qRtBJxH1DHLZCoVvsY7qA5TB+yS75SsjHDrc2vb0t
         O55Rzd5pX2XoH9TCNXTQ7sD1E6pQSyaR/M1+AgUnbEI/+OK2/2Y0UE2mNnKgMJq8s3Fk
         c6MjJUCUV3WGfnj0HmfH41WNzJ814GkoxImaFz7i4Y/u1UdHN+GaOZCdXmgFdjPHEuWT
         rYKJGdl6DgqbVATTH+nO9KzusnyaNCShwvuEl4XZEAcJ23Nb/g4SzKUmnZzu0B8WBEnE
         wLiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216121; x=1798820921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
        b=U/RDZxT/Z1gwTUKYn3/mFwNGaDIVDg705joxnPWqLrIEP+rv0q5bf9SnWynzmrELWb
         WARG1V9c0kz50jGQCIsyKyEC0hYXPumyjxY/w5fYDc/yd1f110zf8lep21Ie4Bmq+0Is
         Jn1gcml5ZUlDPaceYB4oO1uGKrdIl+QRbh0HEufW6Q23g7Pe/qaPFCLHvd8aHJMH5avl
         Ij+1rIj40t3GMBH5yMo2+P7JJ9dNsVpw/RbPoST26aV5mK2h7I2BeZ1ZapFhEKNFhBUL
         0ZdJndsmWQnwW/OQzX7QMHfwAomk0Slgq7T/yJsKK97U4j/IRkALrEQK4GNfjMjCdPBj
         TIgA==
X-Forwarded-Encrypted: i=1; AL+hErEUSXPnVOIHA6nLcuyHoOvJ80eFzB0RsDuTGEHklxucuoV9NC7sI5cpw/cMV/RzuPaQ3AYiDVoiwjhVz3N7@vger.kernel.org
X-Gm-Message-State: AB4q+uHSCRXs7Wg15bik34+N41Ej8dR7oV7D1cUkwcjqNEbArhRG6lgA
	zjt19m3SZ4kFyZ19Lf3sLh9/beTXkGjKd26FzNIFN51BTUEqSb7OC3a9UT17T4F6OBwg6fZkH0l
	fXVaVETI5WTRp2uiPEiTRG4ZaVIiAlFwogSu70vsgMp+jwTCqO+Lari7k+WsyhPcVS4Bc
X-Gm-Gg: AZFdTZdidCXSXOc2Yb58soSwUkEcso9b8gnse4cgV1YusxyFnba6dPdmB7KYuza9um7
	0Le1+8ZpAuOcXn92W8Rxu+Gqc6wOaZLULW8mYxg+CgQbFg9Sis2u59yW+2XG+24Fm+jUMipKJk7
	yyUsXLjD1b3G+v2biaP6tAKS6tMRoWqhQWZ/+WMpfvZt2laDyD/36i1AhIrgl4aoXskWmjeETM/
	KRrxKySAYFdYMDYyn/0JQR3sZ2zjBwpxv911Q3QjzdNG1MF+Ah4KxtShtGtge/RN6qsZyP0ibPE
	CY9Ow98PiRq+EAozsGTm6/pxMip9tM+GvVgI13ywHjEic1qWdWj25d+SonllSCwa9OUzSs7hHmb
	JYu2RycVtv/0hUtt95HNeQlKha2+DzUSN7snwWEzBUQd5WJCFKIv9b2HduT3aHFhAf25+B/0IL8
	cUZoVPMAUSR4RFklk=
X-Received: by 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr11491780c88.30.1798216121621;
        Fri, 25 Dec 2026 08:28:41 -0800 (PST)
X-Received: by 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr11491752c88.30.1798216121076;
        Fri, 25 Dec 2026 08:28:41 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:40 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:42 +0530
Subject: [PATCH v2 06/11] clk: qcom: clk-alpha-pll: Add support to skip PLL
 configuration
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-6-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: 6RAEBYLu3dkowIfhgL2XxlGr_B571_sR
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e99ba cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=0acwFryUwAlR3FHL9NYA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXw6vkZ5vOtsEY
 AbIHkvH32eKBiMC1RuBQ9r5B/fNjiomnTXKONLg9flyqvr3UcDKCp4AzOUXD54XfvozPDaD4lMq
 7HBpOC2MPTnuvWHU5dPNd5Hd9c4ylaE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXxOVwlN18fjLt
 z+druHKaocXSxDKJcg29YutFt1Id4YT85W0o8oueNwp8hgjahb+hQyuT8IlsUuVn3BP0ZTZvTX5
 Ln46kxJG85etn4g6e3pgcZTjbg/Vox3ahLg2eCDDT4vceTf78XxBDWzRfpcy9IksyTxI/PJJTEj
 TEixKmWERKKH47FWG6YvTlD2Pm30iWc3wuKRpe5mNmTu/cuyMmK6Q8pxROOJ/K6fBTX1FTR8OO3
 2LvJYfsL83mM1jCVj6MlqF3lqkd1qJ52oUZbpQMgz4LudcPpzN9k3Wra0m2rUIIK2KZXzXfuJW4
 RleKFpIk0ZGiUgKph0GOGwk3uNVW2Yr3IkAXV2Yu+Xq7RjIcVcb5SRPwCmVPoWGoymQ/LKN648a
 WLUbYkUQOWSTPRnMdJN5YWeS6lmZrJD+0Nvt44SrNS5lgkPSn5kmkKqWWQue+eyGfcMg9FA5Hoy
 LlU0NQKojV2/mEjK0lA==
X-Proofpoint-GUID: 6RAEBYLu3dkowIfhgL2XxlGr_B571_sR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

Some PLLs are already configured as part of CRM(CESTA Resource
manager) initialization. Add support to skip PLL reconfiguration
for such PLLs that are already configured.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-alpha-pll.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 4843855ca66d7c34b6fa3e7cba8cfc5ee3597cfb..0c6896884cdeebd0395a2ffdbe4ea4181dff5b01 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2348,7 +2348,7 @@ EXPORT_SYMBOL_GPL(clk_alpha_pll_zonda_ops);
 void clk_lucid_evo_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,
 				 const struct alpha_pll_config *config)
 {
-	u32 lval = config->l;
+	u32 lval = config->l, regval;
 
 	/*
 	 * If the bootloader left the PLL enabled it's likely that there are
@@ -2359,6 +2359,12 @@ void clk_lucid_evo_pll_configure(struct clk_alpha_pll *pll, struct regmap *regma
 		return;
 	}
 
+	/* Return early if PLL is already configured */
+	regmap_read(regmap, PLL_L_VAL(pll), &regval);
+	regval &= LUCID_EVO_PLL_L_VAL_MASK;
+	if (regval)
+		return;
+
 	if (config->cal_l)
 		lval |= config->cal_l << LUCID_EVO_PLL_CAL_L_VAL_SHIFT;
 	else

-- 
2.56.1

