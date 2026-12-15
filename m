Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354910;
	b=NbcgcpdO7paRaXL71kdI+YaaLAHQL91GAwkDrZC1klElE7kSflr5hpx1B6mCPcdaKCh/
	 zj3NQWXN2RPG734y8UelOLEOltE9Len5n0ci7Pyg4clIzTcj/nii3ILY86Q2FeNHhVtNU
	 urH9RcaDKIgnsUeXwimvqp/kErKQONPr+wW0/CBVHFfD2+ImM4xqiCOOCaoVOGYiLrzEH
	 r5m+PRpTOOfSkIPe+XDFuThV4aYSZS2oGLywdnsCZIH0Z5Ux0mNYkQkf1x0VEdW729CMr
	 TfnjXRDzdE6C15glm0V4mL9DJ8/02yrl7fil5rU1gzO64NCdQIGNyPgTctOOxrxFXyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=;
	b=zO5wfaftwZBw0+TDiWZsQWp1rFr1MVGWBd1tU13VkJ6yeRRfQqKb/gssLcF26dUiUsHi
	 OR23vQORQcxV51wOT3whtMve5T3PMhxLfDjS17yJ5ANWxk71Z+O9mpD64fPay+ICijRGh
	 dSH5Qg4IGjPqHDFS2tjAMCgtN/kgxNSbI1btz8oDmWz251iyu+EfPL79/8Fhv6BmARiQj
	 Ainha7MCM9Twj9zA3QcRf/KSUJD5ZwVcAocuisdRibctXev0iWiTmG0+2TElESE+SNhzq
	 gnc8j83xmf3+Gppnlwic/+19arL6JQub/JFcuIvqOej8BB9Hh6sJ5lXh3htEtLKAzVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GlTqkrP7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZBbcYJC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D00D606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D00D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GlTqkrP7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZBbcYJC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwxfR3110046
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=; b=GlTqkrP7p4UZJrzA
	I+bQbVIdoNPGUhay1uNP3CGEVjXICWK2KC/ALA9m7RuU5ULbeBJ8LG2CTlJzhpsi
	wG4rcJQT66uPe4ZaVMhxhNzLOzB1llcLqCnN1xfCov1ayChQXl40hbAwrgvFaFah
	9AXKd5nNECMmIh2zF3ojAvDj8P2dvsgmU+u74a3NjLsvHQMACWzBdW1ELFP7TOCr
	5htiGk9/ia4YPRm52qBuEcwzJP88PhGgofFSaxB1EmBeSgQpJnhA/hqtHoiizEYL
	jydpZM90kqSBSyZFj8FV5bawaLlwVbYv/MaQVzKY4sDY9JmdReI2VqeOvqgF5PCO
	2Ha/yg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy434w4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:09 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db14347e15so75648137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354908; x=1797959708; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=;
        b=TZBbcYJCYu35h7ABooMr+3thr3+cMczcDzjtg2OEEobZJKz1P8Hd/XLrUfCiA7QltI
         beKJxTjZh/zS2CF6Q9/hp3lpURIQoeE8HYps1/a7tlsKx1JOLQYn8/eipgBaTMoQcVG0
         bddliG/hC+egiMZGN/EDkGSnB4j6IE90GSkF2PtkKMav1ONaGuh6S8mGOnYGxRrWD0hd
         KwFEZ0CmiVeynEAGdwTW5HbnmOtbR38MOB8b8uX2JmD42tAwS+JP+kl5T/apeMQppFR/
         uuWEfPdSjg5H4V68GmN8hIkXniaa2QrOYREQmCQF3fMBSAyaPuXxsd9Z8R98DSjXxYOE
         Mr3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354908; x=1797959708;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=;
        b=BsL+nIdX1YuSjM0KTPsxxN8RPenYQSmgFnYkHXNvtXnRGfRnHd1hjw3jEi4I/f7Nrr
         u8mxKHugtYPrIuoexEi2EPIkZMYNJrTDy3ukRMobiq3Q1tyXdQXErFPzlRBb0TsaLZpd
         9Q/YCvy5ddwFkPPY+6Ba1tsk0SxVFB972kgB4YOaec4FC3pa8hWRUmOzukd479aJl2EK
         n3OG7z6hHL/A78+YMTkgJk7ML9iGDVGNUDB+W2V1NUN392DR83GbfRVPXGP3FwYuzn2u
         +M7OnGPMJK5V3Z9vhiKSfzHPrc3tUu10iOEjB+wuI0fMNoIwtpB6gHynY3SHEOhM0AJE
         prbg==
X-Gm-Message-State: AB4q+uHCJRvsP9lmJfl6/p2W0zanS0pQzUkF+ey85iWqpVnLgWmsq9NN
	NC7VNphghaijCqbnfRFJWVtynlfQ8HPIXJiwcpiRZ5DAovXcTkhH8KnGTw9JVxUOdF8ZdGxE3jd
	7RRrvQHUiA3UTNs/pHau+QqN2ReCWi/gFlXVlCulcoqIXm6BLEXJnJfaa2BoWXtCWubjz
X-Gm-Gg: AZFdTZe7FbZPn+yKIHUKxe2QkTfObyrUrYAWPgtbTCAX+6Tg9NcOAu8vm2r3rKekD2J
	Hjbek48+AgvAZoSuy6hdP0glTX5+zlnL/imorB0YgKLX8RtOpVu9UbH+3TNr/A+1VcUaWhoQ+4f
	lQt3wwhLS8EGpNTMyY4zcqI9JuLz0JKzmrWvd2FaugXbPycMnbRoZNFmFwF9MvlIBPqJ3O7lFdh
	l2RVMjX0V9zoF1YiF1CaBuu95a5rhVf/4afIocjvIu4GCEhX/6ZDQM/MIBFvufcaJRVt8/0+mqv
	ber1DipwLJWZJtyq/OmBTlMnqmES0E8LZ/zUPV1Ufl4Q+gU0m0Rm2PR0qqMbZsCv9HDzHlYrd4p
	mg4ERBv26Inss8sWPiV2Iz1apYOakWdaaIx3Ve5pVRA04ywXxrXgcomkHneVRmt0oRXbibiz0uX
	HE5bWJjJF+5woFBWmmmnstaOiK37JC3BLTaAKlpwSRGjUP5TrgtxRk5n/ofvu+Zt80GmKsJH8q
X-Received: by 2002:a05:6102:580a:b0:7db:241e:c31e with SMTP id ada2fe7eead31-7dbd02d0ccemr71355137.36.1797354908256;
        Tue, 15 Dec 2026 09:15:08 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7db:241e:c31e with SMTP id ada2fe7eead31-7dbd02d0ccemr71326137.36.1797354907655;
        Tue, 15 Dec 2026 09:15:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:46 +0200
Subject: [PATCH v2 08/14] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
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
Message-Id: <20261215-msm8974-usb3-v2-8-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ie+HQTxP3XYoUSFlTfHJnJeAxOBIE+w1wSnm1WJ+bSc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiadsPmcuPd7683H3KIvNt2clyP5XDSz7pHRXc6i9tE
 nljwT/ZTkZjFgZGLgZZMUUWn4KWqTGbksM+7JhaDzOIlQlkCgMXpwBM5HQT+z+Fl7/8ThjHPq/R
 dZW3/B80ed4zkaDF3LWRLhLy73mKlTrdnu+06A6+58j0o3le/CbF/Smue//NmjBv26VQcTFft9K
 ygrNn17mblXgmianc4Og6k8l6scxImXXiYR1fzdVsug1lJUm6wWyHD5hu2Bg1ffpy84WvIub8bW
 FTtbNz339/buYvBbnYG6ENmbr2yXEPfXVO8BVG2515wTdVN2CRX2qMfg7frw/buRQbYm2rVs192
 yIjmlv4++mVQHc1I0m9mkI3ozQrbrafGfvnNK73PTxzwrG8e//efdSfLG+w45lvxiLDBy337ola
 JvTrzTkjdHqullzFo2MMs5jyP90z5Uuu+7fs0KqnXCYWAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21759d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=S4aZKQHIhP_xWOeTRIcA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: qGF8I7kgt58fP1y16k7wtDOkyzmVnURX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX0Cfgc5WBBjMU
 swp6i56B5tZOigQdDuF2omupNXz+/Cg3DPMbeHj+KeLjyd0zkAe41WAFKAYnqcBpHUC8u/fpNST
 JfKkK17DQkjwh/ouys1owV0LzfudvYYm1XF1U30JnHBs857ljfqUg7jD0rdHLlt1bFKfC662fA2
 OWljKI6E6/9lXydMB1C3sVSkgfayB5LGDLp8+yV0OK6lmypcrfoWlXcEb85JcxESWNT16WeySBA
 og3s8KFUy9QVW7zH9uCAdgIPitQ2hdSlPFFXX4zLG4pwn1rJ/5mMMKbw1YRqhxm0BB1x2jxEqnY
 f1ei0yToMJIHA1RDFUoixCJziZaR15nqbX2dVV5qd8tn9riP8knxGcSLEd50dyQgOQprBXM77YV
 2Lmt/NzesepQMurYt0CHzfKUGa8CcDXf1F7b1gIKvwVTM4myLXB77ky7UUiBGId2YdEQgFwFWPQ
 rQ/RdomJlZh2dG3Km4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX7/JjKgEZ4sPP
 ZTuxkjWWlg4c8CI9G/QjocozEy5dZbMXKrvdSzR25nB70rjaCE4riFUawaQXTKZe3i/iBdKQggV
 wGufRQvUgC7XtPARU2nH79QMR/f1WVI=
X-Proofpoint-GUID: qGF8I7kgt58fP1y16k7wtDOkyzmVnURX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The XO clock is optional, but any error getting it is treated as its
absence, including -EPROBE_DEFER. If the clock provider probes after
the PHY, the PHY silently falls back to the configuration without the
external reference: the HS PHY switches to the core clock, the SS PHY
stops using the reference from the pads and fails to initialize.

Use devm_clk_get_optional() and fail the probe on errors.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e90a1383d435..f3a0999f6f6b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -517,11 +517,10 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 
 	clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
 
-	phy_dwc3->xo_clk = devm_clk_get(phy_dwc3->dev, "xo");
-	if (IS_ERR(phy_dwc3->xo_clk)) {
-		dev_dbg(phy_dwc3->dev, "cannot get TCXO clock\n");
-		phy_dwc3->xo_clk = NULL;
-	}
+	phy_dwc3->xo_clk = devm_clk_get_optional(phy_dwc3->dev, "xo");
+	if (IS_ERR(phy_dwc3->xo_clk))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
+				     "cannot get TCXO clock\n");
 
 	/* Parse device node to probe HSIO settings */
 	if (device_property_read_u32(&pdev->dev, "qcom,rx-eq",

-- 
2.47.3

