Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730440;
	b=PStv8o//G3h6H89fbQ/hhk8vlURKlfQDy9PC9I0YWt8f33qnb4kODTNNm9l7wU0eKaPK
	 YzmFdJX/UOTOTMIGBCP1nYB+TrPNYQeEEBMlVjhLMFU6O76Dv0lUU9Fu6jYffJmhyJS3N
	 Fzf+bthCzJqtOZjlDw7bHQD1vkyYYI4IVUV83AYnykVc8F6etzZa/E06UlOJPbiaHzXet
	 om/F1SXIYNo62UiMtOpmie+zowgoX1Dn7W0ni4WAhNwjXW/cB63cz9P9k15TEPK1P4TMx
	 PwOfmw2peEuQamD3pc6HykDevnpX6dtWNlkFGxx5kBZ1CJDYcRjbZ6Nae4D4j6O1d8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
	b=paTmT0WnOASMSD2UuQ4Qkqeo8wL5nfhVECTxmIwZHy0y6DD5NpOHOBzu84Jq/bvfe5xG
	 dtQi28CrH9d1C5vOO4jvXmSqdAFThjG28Bf0a/q0OepU4d7D4WxwsMwGARFen+WOl6Gsv
	 sFf/qT4OprC69qWMvwana9QW2cYsTkzcwDX9XkiD2T67TCtMEO0bP8Nc5Jd217yaCR/cj
	 v1lGzPJOklRy8gqwYOuOA2APnIwUsVCMMoF7zM5g1MqfjT+F/P89ubkuTbg1FA4NFJ/Yf
	 Mfck6g5uZZo1mCo22GMbQ7FOSXDCgn+RNinK/jr3uTGURWwALpW9npI9DNl8diK+Ehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3pgh4aQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PREPUP7k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911F6606A689
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911F6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3pgh4aQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PREPUP7k
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfilK688906
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=; b=n3pgh4aQbw0ZvqtV
	peDGPN2OsAktqinsMZ5bHurI2KuRMnEV0OTQkF9ySeChz0y/Gp8sYa0wpytooIYK
	NhW11aRDQ7zBhVUnwv794tMbnAr7kr3opmxfoiZcfmsy73sN21wETY8oiVevFHMF
	dQTJ0Q3uJ5caAe4Lrh8S0SweNsqc5M82y7sB39Ffgk0xpA2D1hRwzFIzo7cnatgX
	4cV+OzzM+mEvWbdakBXon7VGc0+CsmdXB+3mxruE4GGkjtbr0J2vqZf0BBZdWULU
	8APIuPqphgnsI59BECvYUZ4ZWBx76ic7HMMy0tTO48/wAKuyKREhmG0gldjuNMCd
	iE8s9Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y0h49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95266775625so1596397685a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730438; x=1799335238; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=PREPUP7k2jvkqehjI3s/DYw7XBVin7ej/KuYQ4yqw/W9LfYivmXPZx4AkiN8ntaOT6
         3TQEfc/oj7Ih4mEPSigkA+3LqQgz3mKTWA7GAvqsDPNm3fQvsNw34mW/IDaN+cT2BGJz
         AokT1rqm4Ll/mMEw/Y85XHpeFaRgnmYXlCl9/nHT/eqEQwvxSNY1jtTP8XmDWamS3/Hw
         deifuEsxgpSIhXxNTkmqvCFQkbyrgcCWOjg7qIn+YHuiCoDTkgkE1Irz4djtIkUvYhdY
         +kWFmE069NVVesMFAYdocKJFPiRgbgVz+FTHAFrKmaGuhCQCZsGICh0BjHIPUL0gz5Wc
         0JLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730438; x=1799335238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=p57PeGTQGtT46DT1iikutGHwKyb/vLk4438htamee/QOhir9MUIL3FGQTg4Jwrzd2S
         jSeDIMY86ggF96FNf1ecvHzmCjrSdXGhH3Yhx4tz4M5gSpHnWFvs98J2xS2+iakilsyz
         JU0rcfY7wCNy5YmGEQ5fEzCIUnE/DDBIsXcUcHVGr1RSV00OFjD9cipIaYWM/6ibXVky
         ocgdd4QB2jEBHj7VSU+kFNqeKDhGmqRJzzEfoZFfEGWjbwW4rmYMFq7uqoLE96oNDoVE
         /LVRdZ7cJx3ySpXRPjT7XxyiKtge0VXmgYF+F8zps0Id0k7iK/a5N7Ydxsvo+rTL3MYE
         mVFA==
X-Forwarded-Encrypted: i=1; AL+hErH8kGk7fL6owylUZ+5tso1d5aKPFhdTHjLC0bYKu99p8mWqJ7ZBbNYwZST2LyGl4hoH0OhS4uoATR9c2Lz6@vger.kernel.org
X-Gm-Message-State: AB4q+uHfYBFeiDjpQU/yY0fVFNk+W3yW4DTqczTW571KWswWQ1ALVkiR
	kOr83eaWjIYzpclBXdh9wvZROQ4DUk8wp3htPaoq4hOy3uw8wQME5NA4Ggch27cplFuDeckvm0k
	IcVAVNBBSZCxsqx38obrmOozpTNYm1uqCKcJDzrh3e0fIurYzg5TenBgAFEQehaDXi3Ls
X-Gm-Gg: AZFdTZd8oojeMhxUcy+2v7fiM1wX1IbVuFTNUpyIw8XwSt4IYSTZDdgyH4LxVYcqPPG
	SxJbcQJu/Ld5ymXtMMhdL4FbIg3NdUdCsRrANHmgBdEVn9WQKRjc+ZZXjH5npnGPCvvzDPaVK+p
	8HepUFvPfOWyVPYmMiweUKf6svdYeyDh/3Bf3AddixKdwld/Fn/rE4NQ2ZumymKnIFA8enUpA6b
	YfzLNT95xZwcMeSU2Mj9S25FJ+CfuxvzvO6OSAdEjj7wocwpspFipH7M34ZctvqbWKfCkUJ1sC9
	t++wCSympe3d3rc+4rJ+Y5xOXwSZynzJN2C8FXqBlPcVCan4uD45kf6FzAoPUXDE78ooBAJyEWC
	xB62a13AhUgUFQuHvf/0mnHn42Fqf6VkLanoufUbIbK0pvz+Unkz7c5fS1F864tF2q5yXlqXR+d
	xN+xn+mSqFN4Z2JqPtUz4mHOqKPivABiMbtttgz+jeLQ+NNDsouJJBB37FcTZLNjducEFhtzQu
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046720885a.67.1798730437721;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046716285a.67.1798730437172;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:15 +0200
Subject: [PATCH v3 2/7] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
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
Message-Id: <20261231-msm8974-usb-hsic-v3-2-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1172;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHwuoCpoiNuKu00kQDGcJkJEeLjfionfVxsBj8CY7U8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK5JNhk7QsLeKgXoiyiTu/guRhQXNqCbE0Ac
 /qDFK4bHmKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuQAKCRCLPIo+Aiko
 1b/WB/9pFupD4Ri/1vWh3vJU3Cg7o5pbr+pB+yQTKd/wpvpaQ7hQ/dTYcOhxf5z+U6z8LqneIJF
 B9ZRfeyQy/UtpRApI2fJdQy/7NHfGnecXucV6LeTs71JpZxHLULfFqwIRGLi7AS5gAgE8twQ3Rb
 ytvPX1bw4ZCeXY7h+RBWFwTbr3y4PnkzRzlLdQ/bEmhOrpFZNxL0PLWyROVVwic5l76zWFutvUm
 SKG4UHlRf65LVu26KjfqCGxtbIc2l+ffs7YN2Qe+HQpj4fPHosZ8ayFYK+03DoHZfpGNepvl4va
 3N+ZTiDnSXem0pWgK5xN0flj4ltiJZ/xkKNvQJ7/TxXGFoUk
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 5XDXWsklgJw4oGCjViEyoc0eKkTeNqxo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXyBT736dJ1MZ0
 aThgNxak71l157UUhbmI2E93YJFevffwZ1Ew2WO5gDEiD61Nd4GWsdXk0yar9JlvuTtQ6c7q0Sb
 mlEzArSQ9wiKxYuoeOouZGE2eUi7dtA=
X-Proofpoint-ORIG-GUID: 5XDXWsklgJw4oGCjViEyoc0eKkTeNqxo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX4ziPfb4i7Gtb
 tlw8Q8SEIyGMmXlVyehZ+vjdBo6KpEecF4pOODx/OPdopVrryeojLW2aLfyx9JhfXi/5NFZcRAk
 evUMgkZj5hMnB296/jGoxvtl1uYWx5zvjp1WCc25CntLqtnTrwPQ71aNqBdeoMpCijOKDMl5MVm
 AzejKBLfMLQimpsP4bscrzJdVHipXTN+BwtpZreLETqFBAe3fkjtnm8w6jeMQZWXrioSKUDQoqU
 a3ccQeqCbDh8w7P9tOnk7vCven8IOEgp1HXxpWCR3jOmaJscqyr/BXCTREhYkkGSnde81ife7ap
 9fAtQNtS2Wb9jpzsHtiEC2l5uoDXqMs/GVwN69KrBRwUUa5b2U8dnP7XFOoW2icmloVf9Vcj0+G
 Bv+rdnSmUMKbIXDKDFpQDI8KNJAf/nQkMMyNKK644GdcYIk50u1t+wrgwNUJjLtpLa1ucVYTVIM
 uC+iVfVRZDyDl5Gv+WQ==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b3672c6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061

The GDSCs of this clock controller sit in the VDDCX power domain:
consumers of the GDSCs express corner requirements (the HSIC USB
controller requires nominal or above) that must be translated into
CX votes. Allow describing the CX power domain on the clock
controller so the GDSCs become its subdomains.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
index 378dfe7854ac..7a305c6298ac 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
@@ -39,6 +39,11 @@ properties:
       - const: xo
       - const: sleep_clk
 
+  power-domains:
+    maxItems: 1
+    description:
+      The CX power domain the GDSCs of this clock controller depend on.
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

