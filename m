Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360713;
	b=J1VS/I0BlqCvNb6NumXvUFOkBmestyBhxwNCz1m8tvtwNgk5t13VsZRlwTNjq7VdJVgN
	 gukJ9jzQw3EBvEvUXfEZFUTptKVqiD97nPpzd342SvMwtP6iuNrHczY3zC263ZOEHgu9F
	 HVRBQv56xgvRAadll6hEV3i+yR5BVnHeLRhGMG4ztDQy3TGAPc3+RV2VBWkpAWZm9fAtK
	 YSnU0UAhhOK8J1vjqc51SQwMwDSX8JdFFTz5Iz6kvLCJrQHyNFlTXGP1PHlHjyTVD+3GV
	 DjzuihKKDtJJCTikxgKXU7/rKYfWAauLfSOQB8wf0OiXSFizv0nteKfFE2qrsgOzchw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
	b=zO+tbhm4cxliTPSwdag5U9w6VYNwTIxytJYQgBxCD2gBsJoYCYU/EPsUoTR6tM4FFrCi
	 kwn6H/4yN7YqQuLCy6TJJ3AbGMtulwT3u3f99evteGEqOP1gTn0ndGR7gYDZFnx9TEaZU
	 uLMHaileYbUWTJkTOwq6qJdqF1iyOU3bXSreGOXZt107F8ABQxFq5113l2SXSdjJsa6Pz
	 OaYrtzBRzGkI9+OV9xin7DVs/9ED9hbeSgB7MIcM4W/iPbM7U8V/wWfv+xqCGRXk8rtng
	 UPQSZMm473czyuzEnyjnpaRXwGrnuTtjT0LFSm3GRCsrklosFwMpGEYx3ilq9y/+15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNEAmK+Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWaerVyt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAE6606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNEAmK+Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWaerVyt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIeA5h2029174
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=; b=WNEAmK+YyQTdjCZ8
	PMittxc763WAQOykPUOATlMTRyHHHW0cadgJDh9mIVgs2MMSSZ/VQuAoTxHHwvYG
	ZhG2dK3JaupPnEnpaYl5/wszm8SV8TPLCd8a+Hfb7RzSzQdf5LOJB5wUnXzavEca
	CW8I+Tcfyc76/2Bsdg6oHqPCtB2ZCAQ7TThAYXwk8RhKpNxo+eoTeRJ9eyFpHjTg
	UTeb2btTPRxl+7PKJkoqh8iWxZeKpcpD+Kz67Lnic6ILLsmeDPiOB4Y8uYdCb3oc
	uWp+C/7ml3YVzkPNqQNIGF+bfPYXqCvqvS3TZ7XTNeHFMdyqM+oJOXfS//E95iN9
	AeiKbA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f01bt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:52 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9211d51dd37so24439706d6.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360712; x=1797965512; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
        b=PWaerVytYfr7v2wU5Xlx/YU3ZDB8PoGB2uFzdilR3wfWq+7m5xoSJU50ILdkmxESxk
         IqK2tTUoPELoj3EhDeYVBB7fp0cQDPIkbu0uT8/El8CQAa2dLf/uv6fAT5nE7Ip59rDE
         JQqnrAMrAyAwLL9T1vzQNF+KjWPQiyiAC63WUSNC2SMzTsvjL4ryxKgBRFctOOEfpjMA
         nAN30DgKYLCCtVZFxBPFn4+bxaegwdsy4zt6sG+hCECJ+meUcXmIr/mHrhNn0P1Lg3ox
         HsWUeVfNoElr+gfUEbHKpDyY0/rwnmR0P7R2WlLuEuWUlx3vvGMLoX4FavmG9N0m1+N8
         NY4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360712; x=1797965512;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
        b=1I09WAAtFfUAXyhE8Uw43k1vndSVtC/aP0mA/Lw/F1yD1orlDeYhWe6XGR8slVo+kK
         BLbokL5Um/5B1xNl6d1XGE40OnD/DIEb1+DJHyPtg3klpUHS5IYF4hASFQdxB6AT76yN
         DZ8qSC9lbJAuNPmKzX/cZpEHXbMJ5LgPCQW5M8xqB3wZSP99xrSlqc3UM/XizzpndMqD
         6QfRNbTJsB6Z2LgFvLA8vhsAYkOZzN6XXaR100bPg8AWlZD4i2M154omFaM27srGnCxW
         wv2ih0JB43nRHB9TYa0tqb9zj4WyJfVzqKCr2TFSrPWpWOxKdXca8JpgGIn7AWhKJiMR
         cxpw==
X-Forwarded-Encrypted: i=1; AL+hErFhQRP6LMCWaR3fd8TvRckFrOASJqWmJlxVGcF4Z9njJlHT5UuEF78ukFuvyPUrjlYy3zg0uVIB6w77r1S9@vger.kernel.org
X-Gm-Message-State: AB4q+uGxHX/Myham3K+FV2KsuuVq8OG4t0yaMWoPen1ELUwljkeF/PoC
	DmFrfCvRssHshA124zIS7Gw4ruQ5TcZ76BEZ1o6EyoQ9uF5sUteX3eOZ0AK/+MZlaDyRjVmGi8h
	4pPbUrF6Suc4DEvxJ1LxGggIMNBgpFg+ho8H9c13rRlhrOEuJNYbsviw0px5V2tVmpcmS
X-Gm-Gg: AZFdTZdAWfQOlgmSG74FCSiWabTyrjeuCFJ0LaHSBcQRg/P5Rjb8//f+eJjQHpB/o0e
	xQTMzOcBo45Xp0qTlDPWIvZYTPMo/b2PJFzGwPOMun9AF46c6b4BfKFTLCPbaz3CXsnTYPilXY3
	x86sCtVky7Qj3MW/cxSur0V+xRlQ17ZtPLcp5E3k0cpK81+di+o3N48UxWGwZqxdaWCZprkl61a
	0dLpI+GIB7LvsHzDS07SfyBgZvwUQe+yIeZ0jXorhmnGeL5WlzxxRaVd0L/VFlu1PO9KoVApBHc
	/3jPNLc8Zyx61sNmoqdyMnS9+NToq7s7PnJ8NAaSInuvMIYq6iG5NdhsHi91UjWtxyZIeSvOW45
	WjAPL9Ky0se2QUoQPlJ5wszO4zC+Wq6IA/dvyahaY/NYEJalLNhi7+dIDiErRETIemAEohdjbX+
	+kh2Roqh2T1Poq5dWFRpx+jMr+bMnZJn7Vgup3JQAdyMLJBCyFDGaaUFlCKrM6y5Pey4pLKUeH
X-Received: by 2002:a05:622a:481b:b0:560:2aa9:f7d0 with SMTP id d75a77b69052e-5603dd6ccf9mr4839281cf.12.1797360711636;
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
X-Received: by 2002:a05:622a:481b:b0:560:2aa9:f7d0 with SMTP id d75a77b69052e-5603dd6ccf9mr4838831cf.12.1797360711212;
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:40 +0200
Subject: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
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
Message-Id: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1028;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ym+70tMUP5jpNov/pfFZFqusL3zm1NYcNjQ/opwc0VA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw8CDy0CMup0GMFdIV0GeDhG4kzy0D+PihRt
 59bR3TceMKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPAAKCRCLPIo+Aiko
 1RW2B/41GOVVWU4of7bSNiXw+irjgLkHHssZauWXV0jh8XIz2W2Nh/r5lYf0DYvU+6TAbvvFPbv
 wz7zNK8EJb6bFfi77/ZZ+vADzMPKWwnJ2FbithcxlhvOi6/CWxGFFMzFZ5K72kf8R2osLXwcAHT
 qrDIrlV1akz8kDs2DoetXgF59cV8oyJTRohsWlFbi0I1LYKVNC1ZVPVjtjMCmRW7q9mbJHnYSxk
 gObBytoNb1FGyAb5aVYI2VwYDD5adLk09apk+DhpJHdXoV0SX0YUb65Sk0cl/73QataLkgAf/Ck
 vDqioT7CmjZfsRcLfEVmJ2Tzqspe7kVJDrIz0VygsH5B3bzK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: WCLrSzz24_bWwl7yVzmPcyuTIgWt5JBp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX06O6wG3fqI1F
 xOcwzThZnmM6B9QEabuSKQ2VXOv+19Mo1U6iddJ/z70gQ9nky6BzWKeiWFq22tfQwjRNDAkbIXC
 3CFQS0ySUnts5BGq/o5wz8DwCb03b4Sza85NKFQvMxBsWU8hKL4XDnmIIawz7im2ibN7965SrZA
 AGaOTwtfBr78CsGcduMPT6kr6LZ1scniNnreGtqKFImb+/1Oyw1YrBkyuRPpkupuZY0XMlIdxap
 7CURjTTZxwi+Vcpf/am3oOHd/GM97/ZS1eIlqFEccaSk2XUcxy62deaHgrzYu0cK+CH8HOeRMKU
 3j5+ELcbWgvG7tCNX38VWzNxZmjc2LRSzqQkk0LtrgCPG4Grku++THX1VacSCQOAg29YNg4rbHM
 3TtsH5i3J87HBpAWFSFJdtYXWucJ87IiFfWdLKCa7e/X9bcxLjIw43pAlKS8k21HFc5dM3NyloZ
 OZcvFWftxdCB+Dxl57w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXzkqG4wVUw9bl
 HD1q+WK3+7D48GN1sdViblsGEAu/vlZYb0JzXItKMoaBybH6PQrbwRUSeaJK3jkZV8YK18GnWwr
 WbSwSNicXphma4+rnqshAKzW96SzxCU=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b218c48 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=-G2FjYHkgHLnUNxFrX4A:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: WCLrSzz24_bWwl7yVzmPcyuTIgWt5JBp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
requires the CX corner at nominal or above while operating. Set
use_rpm so the common probe attaches the power domain described on
the clock controller node and the GDSCs register as its subdomains,
letting the genpd core propagate consumer performance-state votes up
to CX.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-msm8974.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gcc-msm8974.c b/drivers/clk/qcom/gcc-msm8974.c
index 92ad35cfb75e..8f2a0514efcc 100644
--- a/drivers/clk/qcom/gcc-msm8974.c
+++ b/drivers/clk/qcom/gcc-msm8974.c
@@ -2830,6 +2830,7 @@ static const struct regmap_config gcc_msm8974_regmap_config = {
 
 static const struct qcom_cc_desc gcc_msm8974_desc = {
 	.config = &gcc_msm8974_regmap_config,
+	.use_rpm = true,
 	.clks = gcc_msm8974_clocks,
 	.num_clks = ARRAY_SIZE(gcc_msm8974_clocks),
 	.resets = gcc_msm8974_resets,

-- 
2.47.3

