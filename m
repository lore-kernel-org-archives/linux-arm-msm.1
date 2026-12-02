Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210900;
	b=5EiF/5TgGxu2GEJTet2e7BAVqkrNW6hi+1XmgnmNcGp0tMGRsLbr/CdUJdl1+Z/wYAAs
	 QZOnN8nI96dee3rQZXCSNsBTOF/EJEZtyoQ8jePIZwNzKYX5QN+kyL/bACCTRAcLkqPKZ
	 aLWhOBCdI3Tm9gW/iD3sQjpwiKQ/wYYyNp1UhuGafbc+FATBvCref5YAvxvFMr+Cqy0iz
	 Jkr6QXtVsfva3bFRJ2Bimbgh6CvJVXrqzYebZE0/7Gl56GkXqlWs4MBv7XKKBRB9hClwy
	 6yzff0mwMWHMVsTY6ncNHSriEulNqM0ighS1e6uKliEs6gzpZkUi2WJ8nV4CggKa9pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CCMUkDiF1luyAoMu+l+v7JjDTv08FCtvm2u6R2KyS4A=;
	b=eA99gNEKEZwD0djmx9od0mqYx0aTvhXTHKuq3RtaBGTE7WDizrLkOEqq9xIAmBuOJYGy
	 dg/+ccfg6+N4ZJ+jVm6IeUpjcUl8ix8jjYYtCuRIkEc10gShSL7fzHYWrlDbWvaqZOStO
	 jczAHdeccF6DFS1HbJzItNne/G4p3vnHSVnBmDyBNMwJ+W7RmDcqlAG8rsLrYgEyc50ic
	 l8Z/seVF0jUXP+NXxYWwHoh3lFZQgr3fEIePnQPipyQ+hYpSlREIruCLJWJuvojwRAlP1
	 rmY0jgSu7+75XE8I7OXX/Moo80FMqLg3kEx4vO6pPeuwszNXCSRal7UF6hRjWp18xLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C4nOi+xj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i+cKatf+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4050606A6A9
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4050606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C4nOi+xj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i+cKatf+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5Gxu4159805
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 11:28:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CCMUkDiF1luyAoMu+l+v7JjDTv08FCtvm2u6R2KyS4A=; b=C4nOi+xjXsA6NqUX
	kRReAoEOysz3vTAEfPP5ZyiDPw1GsT32+/SPHsZsJCx96fSJ0GhpAUQW/4wdbLo2
	BJrDD8xvUvp65mECHxgrUMQNYkwS/IA4Xz6bk4aJOGLnYTMc7WHJcxf3kJz1vpS0
	D2tdbAUE/EvmBbqPEPPk1ZvWqbQIiuYukmxU+rZ/8EexAY0janpWxKnGeQOBRZg2
	0/yvTZGsYdiDWjok4wx+mG3yjEK2hMIxUwu2dalqHzD7zksmJ6mhsG++tN0CK/eb
	frDAtK+cGXpbS7Rv+fBRfrR6kSR+RFl8qGMbtiJwNTh5gGpEAEZfWEiOj2Di7Vo+
	Wu1o3Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a02mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 11:28:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949dc497896so1305504185a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210898; x=1796815698; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CCMUkDiF1luyAoMu+l+v7JjDTv08FCtvm2u6R2KyS4A=;
        b=i+cKatf+ZEaCe0isqamv2MsxB+vdIRtOxoyGcw47mDBv1vMkxAKGH0hlw5Btr/3xUJ
         IS0pcpbAxNsNTx0C/S9O+LN8FMs7rDjrMqgqWbUo31q21bYnJELx4OlHrgT9r0n1AK4r
         P3WIJNTVKXxx8sU4ad2xpuol4t5UXdCgmwpuJ9fadCotwNO7wHP0og+Wpa4kEsq11Dxc
         6qrwZVtBvka0mEvsqJ7GTk8E9OlIfq+yOcjumemVib8xKfvUNKhZm+TmAkZifwXhloc3
         MRwTOzhqcqIbjP0cmFIot0t1cqf1vrnBPlNcrVCpq2lCJAKsmpSDNeBG7VPoTcvL4ndV
         FlCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210898; x=1796815698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CCMUkDiF1luyAoMu+l+v7JjDTv08FCtvm2u6R2KyS4A=;
        b=E4G1jG02LxvcUa0Lg5zOQNqUdxtsDjIXiA2kzkhRLuRIC7xYYkhWJELtED2shObSZ6
         AFbGQZ3jepYsVouIL/EStk1jB0Lqb8fEtCJfXcrRs90Xdm+Q8q+K1O0fgb82/4FcO0nx
         yRtqY4xx0j1GL3nkswFO4TEioqN3RIT5ZIlmg86GLeAp9PQLtsCaKEDu6etSgx3R+jxS
         TNxjM9PnVVkBtJMA1PGLcphDaHhg6e2MVoFKhY8AZ6DZA5Ibd8hU8rT5kMCcN5TQtBFB
         rdbIkbJlYzFO0v2Nxmk78G1E+a9bmOrZe+64ZCNfLjSXArtl33oe/OB6jKnwZrSWxlz/
         FvyQ==
X-Gm-Message-State: APuU4Z9gd1rt5W/2v6X3NoQZt+WybrYkdy9CKsbc3+38+gdcNGzVpSkf
	KFX7Sv9SNuLUE57NQ25nLO3enmAxYnM7mTTDrotGz9GiRD0x1VvrZCGWJn1qOoi5RCuMpfrGDYZ
	KdXo2naZwQ9L/hBJFIXTAewk43v1g1aM3fxb4vh+GLcU7dqsCt2GRyF7jxlDUbtlh224X
X-Gm-Gg: AZFdTZfLpljzlxEpKb0TFk7NwUaWmnLChaEvbHJfHBIkTlXIEvxDd/7kY+uZz3CGaMS
	yzU5T6iD5retFMF5pfNvzPsbvZ+I/ekoiynYB/ShA1FGflpG0VgBHfYDiHAI24Vz7j6KLf9FuWR
	OWglEoWTyrjyGjKsF6w/QzxOlauIdL6xC8wOXMnm0TSUIKY7rF44Zrgn+4+A/1to/qw+HbuiL+E
	HZhZfmKCWDFT3fZ2FJOagxX55/bC/5AYR+/4Ftp1EN0S8zXDyxdYmZiJJUXDB6Bj2AJLoO4O+z1
	MUQHJMskDNcdovqont2NjzMllDiEM6F8qyYgGoC+FA6llnu9KI3q7FIjW8LtuC/kG+8XxY4SOKD
	6j6cNueM0ep1GDkeznIMDTyDwSMv7cSB/GXmmT8UEb8xT3oNq3TxOVprdTbINYWneuN3v9aG31+
	A48Y54ft3J3SyeuNw9Vw4M1jBB1UrBSjE1vYHxLk/J5/Ek3CRgDT34Dn1MV5HMzIA=
X-Received: by 2002:a05:620a:6f06:b0:939:2d77:d6a8 with SMTP id af79cd13be357-949ba9f5f36mr7249637985a.34.1796210897940;
        Wed, 02 Dec 2026 03:28:17 -0800 (PST)
X-Received: by 2002:a05:620a:6f06:b0:939:2d77:d6a8 with SMTP id af79cd13be357-949ba9f5f36mr7249632685a.34.1796210897456;
        Wed, 02 Dec 2026 03:28:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:28:07 +0100
Subject: [PATCH v2 5/6] dt-bindings: clock: qcom,rpmhcc: document the RPMh
 clock controller on Seca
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
Message-Id: <20261202-seca-clocks-v2-5-31319fd8ccb7@oss.qualcomm.com>
References: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=968;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kE+pwc6D+RJkrdO3f8xCxJWSzyc5nIrFEZXxuG2NiAo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFiQjX+SwT4hvD9prG16Q2dDxQCcZjmNkEX
 tdGeP4W9d2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w11HEACU1YNt4wjABJWbTjksRHgTOPd+EF6F4zfN74HvLGBdFXgRWRiys3ivT46nPmcgzxJfc86
 kojOdHCQe2waEwDKAMsmzhiknu+hF6yuv8Hi4IDWn0moO54tovDCTAp7tGAbJbqs9+iMrLTOCOS
 EB/7isaycIPuxjLqu8bfjP37/lZQRkB9hThUz0a3piB80pW1emFDbHASyE+h7vy9uoO0StRSDh1
 nj+lM6pQTAzaJBdrKLMw6H+xLXH799QOAe7L+AEZeRkEKIn0wqJwzAKEeNtIlqQItQ9ntcspKK/
 c0TO6nc7jhd9k/D+dytTJ7u5IdvIobdU4Da6+hYbAUHScXibkPfMjdVLzXx0sls/1lx7odUud0b
 pBtJCeT2NMtfAAlhICb5qqy0NR4zwGGk54cdihFnssO55y/acunYlTJrME+bhT6MlRZcAIHZRdC
 si0m7xq3dvze01nfQKjOb+ewf8suCTq7igORNJxFAWBm61awSuJXIUyOflhiewIgoHSTOtAPcCG
 i7iH3pSnDe/G47DuhB5bYOIPEsEL8q9Cpq+zk25IteZ+uqGh+hMGuz+UB7MTPUMsrhNWJtu/NGD
 9DdZvejEQO7FN0kxSuQ7o3s/mIPGprNHxG4qBZekVGBUqWDhHOrxcOYosrmMcXV9NOIdMi+tW61
 E/i2lhudYrMV4Ow==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: 0DL45Vw8P84kc52WQ3DSJeHj-YaqrwNq
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1000d2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=2pdyNXWkZcuE2R3gGgkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX/yngPBYWks/T
 wV6PxNWYBVi8hNENJYYoNLT6FPQvKMYxOaqxluJzXkbINOe0RadqNFQ+wapbOSi2X1pJhCbD16S
 52fcnvCeQZ8BdOLiXekWkcOO39TXUmKZfV/31xV6rjgnMIqZtogMawQe/ZQBEdvpSVPEnZqFCnK
 G1+aFLNXJXU2YFNfWVEPsZO4cMPp7nhdBP9iufikMbcnaXl+gNFhNJIjx5Bi4eR2Ynf37xIhP9n
 FpvD8xcMlFVf8mpZM0VBpNAETAqYDkogHTGEfZazBJDsQIYwPY5H1AuC6Rte4bqt0likmgGNBFW
 0xrsiy7Br2NAiaE32kb1hOaVLcd4QGcE4qeqHg8N2qrtLAyIQiDKFO2f+mh4O4rZPRMtSCdW9cQ
 dmAihjPytV22Y1yn8MztC9IMW4UeW+Q+sOoxfFDFOWJamSFJnipoxQM/zultRYwLieSMt7Vd3Do
 +5WHyepCwAHtJWJ5ZDg==
X-Proofpoint-GUID: 0DL45Vw8P84kc52WQ3DSJeHj-YaqrwNq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX4eJSOv9xWzxW
 eRWt7qGvZwFgoli/kuNNFWZzL8zCl0qWLGlRy2CgiKjLI8PLI54NfJwsih7RKHNcuOOKBLgh0gS
 bvwcRpC3gqp+3poDkIlEH9o6GzqxoIw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

Add the compatible for the RPMh clock controller on Qualcomm Seca SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml b/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
index 5c9b653bc2aa59ea85582d5bfd9aef5c48ec6903..cfa78198b2c0cca85888303b25766b7b01e2c13e 100644
--- a/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
@@ -38,6 +38,7 @@ properties:
           - qcom,sdx55-rpmh-clk
           - qcom,sdx65-rpmh-clk
           - qcom,sdx75-rpmh-clk
+          - qcom,seca-rpmh-clk
           - qcom,sm4450-rpmh-clk
           - qcom,sm6350-rpmh-clk
           - qcom,sm7250-rpmh-clk

-- 
2.47.3

