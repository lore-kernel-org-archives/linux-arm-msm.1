Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048384;
	b=POb9VAgnDePE39OQSSgA3//oT//xpEBeA8imH/ghB3gzYlxxvE9PVPU0S5kuk2sghl54
	 x9hIZrPeoHFYtMUIa6SrImxF/wwOsDFYQ4bzgdvFwPaOuBaKBp4L9SNYb3/4mTV5MimQ7
	 YADutcPSL5IyzMQ0iicJR63s5ez/IUnWEX+WLd0aMIllQo/w2imWl7DAWOzvxDjLhEqXI
	 NM8YIQztCyM0ocXzkVEiFlOCK2lw+8Zw+9pcYJbFoClEKnfGuSQDQtrzntN94SFBNYT73
	 mVJntq5vHn8Q79QmPhmdcSp+O68EklGLUjtfKY28h75bRHNa7YiHd0PClLeDuiITpZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=wby7PaystOfXhOPlsrNXKszQH0wTKyE+f7bnFoxgZTor2TxXPzcBqBOJZG43zzkAVSxk
	 ASWsA/2mZmtpikv7ZPH1nIP1eTa5JI813c85n9lnMHJnIodwv24u3QdgRJK6DajzhQcn/
	 B4X3R/HNaQVAesKMZ7D4jbYX3qTNWvkIhIP2RpX/pxZQ8A77upvMYJh8+caOVDzbU+E4w
	 w/dPF5e4rt9GtjNktjmNGhKLf10SqdRXgwuPcBdqLCU/BLGuTD2Mz1LmbOEfWcmM52VVX
	 1JT1zua2Sg+CHxJLBxlNOJ9CvYpzp1tp/rhmVzhrIXFZeApI9928jcmO/5nk5pNCi5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Kp/qrnTN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFP3rvgM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE33606A692
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE33606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kp/qrnTN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFP3rvgM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Hnp2763923
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=Kp/qrnTNbTOtYpCdF7aPyuzXtu7
	6329uPJwxpDOsDtA3GzKCBq91Hz3kKEayUp9Yj4TUgp15ST1IbWOdN8+iYRCJ3PS
	GyQF5k2nzf+Qq6U3MSys7oPvHdpAJvxR3c2H4tacKPrQGUowOkbJiNqJ0C4wnmCB
	m588wNiIW1kckPPALfzVxeB1SQDeRYXOQimNg94rvaDR5KLBDbwrUCVvYMYmbgAf
	UNo11n6slIeOLPsnTtDJVHntP+nQr9UIW2ei8L0AnSdgYIBc1IaNgV2tKpKLy/GV
	2bxAuH6UhJlaRDp73acnxlbUsYsWmjR4HkpogMaDtu3d1fqUaHX+ED8a0/A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsd5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:42 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so9713697eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796048382; x=1796653182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=YFP3rvgMt77KSmUVqGh0yiEim375o9mkkepwYhPV8e6a9GP9ijHOJA/AF7rhM8S7XI
         8Ricyqkz1DniR4cn+EfrAyydHHrbE+b4FmqgpsQKuuaduX0SrRnmRNwoskN0yaIdRcV7
         MwUingkDr5Wxjk13E6zMXuQqF1xoQyYWatGZgyWe8NQoyR/wc7EgoH9L9KFhrDy8/xUo
         5s4H6uz2vgE4dxMxVn8+1sx2ilDykC5jAzAb/9ol2ttB3t9C1tIF696xdZjuLrAi19+f
         59VhFc0gGLcH2QNp2R9bChYA8UAEP7sBjcS3b0RWjCkW9Ffom/zgV5UAYxSbNppGxd+7
         pMxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048382; x=1796653182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=eqijAtnbXnlVJDFBptjUsemihsTkWxLGXHcARLk/J65Yx+oa8XN6CYdtityUaxqfmr
         nxE8SqtvCqVuG0gG54lGyL/ABLPXAjh7QAe8Waj4TqlHGO8DsCcmLmp1hqO2ruM0nKBs
         586TiqGt0Bsh4xD3qkuqOwEOYm+oRKmcyF1yoqhsPDKkQjsRzWbKUbyACNKE7vFwgOnL
         lA+7uxBg0T9+Ayrdh5Dw3h/9cH+1SSzWkBl9iUFjB4szTylV6dLzrfIJrvssTsmEaaj5
         RTwgrZCENwvbztUmr4PjR0P1ejyVrDQu7S/NVtuTf+XSASafxRz7HRXO2dJxwSHy7XM1
         OjTA==
X-Forwarded-Encrypted: i=1; AL+hErEAIGQit9UkrED79eN4GUBwSErjDYkyVWv29zH0k9wioY6vpIovniIZR5t1xvkjcDAMw5smNVnzRKYl5uOl@vger.kernel.org
X-Gm-Message-State: APuU4Z8vssb1V9kbEkpKvXdXR+XsQAGNILiXwpV1Pm9bnojXluTptuY6
	7oBHwHUxZwAFaH2MKiV8eKXpSupCuptCG+LS1QoWTqg3nDtOB+tcK9Wi3lvSsmYHG31jCjijInL
	Gl/KZbDuULodLYY0rdrvIKcwmECAOmhPaBp6pMQX9eqLMhW+5PKDQz3cEesb7JHPfnlfj
X-Gm-Gg: AZFdTZcMIZXwIWbqUoFVJwLx+VYIxoYvdSdJfpwz9MGFodd4kufWNl1bAjoyfauVl9i
	Mj20B/a/PUJYderPP2+Pimo/j0gJNU53itZSE0rL6P5TVC/eXuAdEOqwlZgoNGbODR0xV0TL3Me
	g5sUgTyGybQf/r/CoAR4EWq/fYMp5ROu8na2aZ62TQPYA+KMyNMswQK8z/ohxaSc0C6CgN8US4N
	E4wGW9kcQt+uvh9/PO9iQt0hsSdnxsYFw4P0sEpYDPTDbhpXN98xCcZowvBOe0puP7Ptgza4V8W
	yPQHp/pf5lPYtqym+MCVaG/MFvmPhb5fX5wAqbJJpIbUhX4PA+xJh+3jXjzyQeyvUA56XERekXA
	qe0yKiHj/w1tJ8D8xoywjKnEFVpmA5g+5NbXyEAdnQVe+S7vS+nnYH8iJ10TzbbXyObOSqy4AOH
	6iwJZAS2Ixo+sesyEpBg4cXN+Ou8TL2/M4
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr36176038eec.38.1796048382242;
        Mon, 30 Nov 2026 06:19:42 -0800 (PST)
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr36176007eec.38.1796048381657;
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100235157eec.23.2026.11.30.06.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Mon, 30 Nov 2026 22:19:15 +0800
Message-ID: <20261130141919.105669-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
References: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d85fe cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: HmTk8FJ4keUvQnhCHtjWnLb9-DVPEB3n
X-Proofpoint-ORIG-GUID: HmTk8FJ4keUvQnhCHtjWnLb9-DVPEB3n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX52SaApm0VTS5
 umWAHnny6jguURvvNH38zmFgKvsNv3ic2lVevnuMf2Zow3ZWrij7ortTiOIIAldceiu7OAMXSn1
 k+ccnMZIXmcaRFe2zv4btfGqzacWyaI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX3nZHJ3N5+l0D
 1rRogeLFFuTWmmYjNv6UGT50gruvFIAdFSEPq6S4/2bMJegwDh5Wsi3wZd/r03JO9Kz9WHkHTfq
 P2Rih6bWAdXP3/Uabh+4jJuaNwEhQqhwCB/uzyVuJXdxQWh7ZOmJn9PwoZWP1PnNKGiacfiMyb7
 gykQK9j2yQB9I34dsjODUqYYzuONWKD+NqQlCB5eglHuTgmsJVCbiDwRhvO/rilV5iqYDJlRfQ4
 Y/52JOLWIi6zJdrf04PkjZucwjaoc5AV80+iFt0mRyf+nwA16mD4dGsDCpdI7avb8R27U7apAF3
 jrqY9oSg2eNLoMWBD+8zLWOeMM/mkdO0Vr6lMSppswDvErbbznNFTcpWE9uD5DSYx4SBNlCxbii
 mtcLuwJUxISQtjRAHa1QHzQ9jgl6JMTkDp86AlAVj8kytp+rhbRQ08G0PmcpYzW9QwxfE+vaqkm
 kI6R4Ka84ULR5rsSrTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300056

From: Jie Gan <jie.gan@oss.qualcomm.com>

The CTCU device for nord shares the same configurations as SA8775p. Add
a fallback to enable the CTCU for nord to utilize the compatible of the
SA8775p.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..1d5bf79f4984 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -31,6 +31,7 @@ properties:
           - enum:
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
+              - qcom,nord-ctcu
               - qcom,qcs8300-ctcu
               - qcom,shikra-ctcu
               - qcom,sm8750-ctcu
-- 
2.43.0

