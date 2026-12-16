Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429212;
	b=ENtg7AkBCrtNelV7P7n/Cll/od04PAxeEMhDarQGLE9Y1gA+earzpwf1qEv/swQYwN7N
	 2nN89sLasBvrwPGf5xSyusjNYcjghYzl1Vcy0Uf7nES1laLfyytM5zNp84dycMk3dpw99
	 mU9sIC++zyrqF/RjuM0aeHBY+s/VoSZNWQ87Edvgg4Jk9WnYyBbqIHLa69TIl7jT+Okyg
	 6NH59No+TRsyMzZNJEkMYNOLz/FZnuidP5CZwU6amOrrf+nzdQM30OWaTayyBk/PkY8OS
	 273vDqo0zeJjeV4IEUwM48F5npbiCWlsiLbjP5W8XabL7k02WiT9AR+Veb6A93obBUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=;
	b=czNoWKCwwzZcIR0FbTaJbNzc0fST567yYyWOo+/+Tfpzu+HgAcPsY3sIPdRL9fQoU51p
	 Sjx1ybakrSc4hpMeg6ZGcCfH67WOswmQmHSCtCGx+D5PiIXqNLf/YUpZ0hDYMeuA/D44T
	 AeHNSfqVZx2CG5wmtVGsgWi4i6wvVJ6og5TqbdOsrf9rAc7nVRcb5UQiZokjY8k2nMkwW
	 OG3I6oAYfuZpehlumOSD6984RK+mTC0ivDLAWkhpdxigLtv5Z5N3/BpRa6XqSuLIbjnqR
	 Z+WLclBNFsiQgL3hMWOTGKcoqeP3xIntJilg0Xk444DC9U714Smahu0AfDqvw0Snrkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DehvcWvD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIY8z6ae;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D03606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D03606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DehvcWvD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIY8z6ae
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6iF3380538
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=; b=DehvcWvDfeaVqdzl
	quONmbS7kVuCQh9zsYvWbvfvDhlDYrN4M8Ok1xXf3lez1dYQpgVuN+ErdH681Zb5
	xBldieTrsALeyh71yFl8VC6od8X4JbuXaoz6jvNZoLFujPLTYMgRYqIYb4cKwsXH
	YFY0IfrwgymYUVqZeouWlwB3LX6RLiz6YYRQQSSmPqaw/JXt6U/LmaMY91Dqkko1
	Nmm9nCOKB2dDabyffiHtWKa+27cQIrMcN+PqUipy6qw9Gw0KC+d+0+UYVc3piVNQ
	cmreISBAuIkwbsfP1LgoxwZmhOl4jSu1hzefFla523+wKscFovBnaS0cwNSWL2rq
	myMr3g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9cnf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56022179fdcso33986831cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429210; x=1798034010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=;
        b=EIY8z6aeSU3/XaeXE5pLIOWHhasmgDh88DlBT3AU5n/dE+f/5+hIWV27LUFtuu6ni+
         uZajSgJyXm2d66VnXxEXGEojrRrlIBkEllCMvtmDZShFirhvWOGH0ZR4V0Iq5Hmke2/5
         BL6qv6ckle8hACbha2bjK0i3GN5tTVwCKPKQZBQprnDLbR9P2YQLce0iyjSnDyeOOCow
         Fq6sD1rjSdvHJRh1KBdBKf5svUKN4innd2sKjjGjXWgqmXbzgCVggm3gPnMLMqGTxMQ7
         7azeZ0Nfc0qBRw1SnoxBJItMkPGFPZymodv/Ddado3RWXUMdQin0Nr+lu8LEoZF2XM1r
         GHzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429210; x=1798034010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=;
        b=YNJ7arW/fs7VoioUMjbynrO/RrIZlskzMwZQLmG00DiXvlV52LXQ1cL+ISm67Nms4x
         PPzNbFFnqMz8wEjZkuoV56CW6m/WqwFkdhNzZRQL2wbtuV4iqwvq7OcghiEjoWeolk7s
         fy081scuxFfrhJ9Ag2Na/u5ZxivOVfQ6zW8f23RQ0XGvUIULbHEbVxeA7JXyz/lTKMkt
         7X1yayRyYl6Yvw0vgd3dxkZMu+/M9bu7BU+SQrG0ZA6NilZl3FWj/7YH77RQCZVCwaeg
         J/iS5ppmwfKR7NKJvF1AtFOWqeIkd6nvtSh6aSQsop+pE8+142j9jiabpycr5afQvJjB
         CGzA==
X-Gm-Message-State: AB4q+uHMoGA6JKQvdA97QqbVtdqoMU0jTAnU1Dfvf9Icj8EfoW/gLz15
	CkKVxIjapnew6S+A7mrjfBKUcUmv4R6E+KfguTdbJLkxv4Jx2yubSZ8hnOlC6xu01Rk71qUKrfL
	5mS0tDqRkmchW/DYbvX9NFmVvB+WHFyMEcrJ0L0IabETB+ZEDFNJY+eKTKuAIAx/tevfD
X-Gm-Gg: AZFdTZfOLkP3ala6OkyeNUZpqaIHiZeMYAo3nioG3pozKbpv0z3CRuDxdxIJAun4Aon
	I16GYV3E17Ha34XxsMojMM7r0xSS/eYLPGNKG3p0iiTeQ9CGTHMC/Dw8S7a7OMk7YLV/rvlENxe
	HtMPH5iISzQxhBTf52PWp6gYTU6/flZro0mmaQ0FKC3azPPGn3yFPXseWbIZT6+ygEP2HiCs+Ra
	DxLZK5JDdr+xcwaloDP9P2xo5Tp27hIoVKX1EkKRUbWxY8i0lE57vSzg2O9KwqIr5/HLxO1fE8N
	qBiBC+RkDOYZitPWk3anVCP0Uu+8GvWsWATeWfeOQko32h/+6XCXdcYyAXtOOCzzEWyouyqIbbE
	5S5o7r591aH1mxICTQSnf6wQ0jHg8Hgw9w7Mx6YayFGgdpPY4V/W0uodVHrgr2bkNG3j9H5Jlgm
	UNkDb9oOUUJ4bleLBZKz846yACEYLs8EkBp/a3jNzP5wVc7rrSfWV8qS3Z9UvajW3IwrdNMqDZP
	Q==
X-Received: by 2002:a05:622a:1a86:b0:560:2105:5006 with SMTP id d75a77b69052e-5603dceb5ddmr52163611cf.26.1797429209653;
        Wed, 16 Dec 2026 05:53:29 -0800 (PST)
X-Received: by 2002:a05:622a:1a86:b0:560:2105:5006 with SMTP id d75a77b69052e-5603dceb5ddmr52163111cf.26.1797429209096;
        Wed, 16 Dec 2026 05:53:29 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:53:10 +0100
Subject: [PATCH v4 2/7] dt-bindings: arm: qcom: document Seca Ride boards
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
Message-Id: <20261216-seca-base-dts-v4-2-2a286681f848@oss.qualcomm.com>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
In-Reply-To: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1506;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=CugslmeZUmGCsvcEjUde/RSzGYVfi4AOsHKjgLl4GnQ=;
 b=owEBbAKT/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfSds/DnUe55SmMnKP149PaL1/65jXtWaIoL
 yCytX4Z10SJAjIEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0gAKCRAFnS7L/zaE
 w3h2D/deZKM38WGE0GU0+LX056AZdX5c3/7Ozs4UVmahw0We4RTgfgHCtBfKfrcaYaXcMKIn/w9
 OO3x5DwnS6aodp/SIgO0yvDPa85vWb0qZ+LDRAoGLY4ti/VFGSmYppq8ci9xPceafBwiGFFL2X3
 9Onxrvqz7gdjcKAdhzIOLgnPFWSOVM6ODQFlC4oRyybdry6Sl7tnyiv6iOJDAgb95z+AUYXQH8p
 F/gOYrvEG5P3iEBoL5WlBk9wCj20VaKS6SeSrbYe3KfON19HRPfhBFBFPdxr8w1k8LWmwBwm86w
 NWsObEZmSf/yz9LN5zdqmzPNdocoXw31SlLXmGVaHTz/9fI28KF3xKMvVpWjWOBlC5ZrJaqqgFi
 pl4WeG7v9GJypPYvsAmclT6vMef1uNkNR5ZeT0RRS9OVix76N2GxAI7Hknv1wajKJNyx5cZRWPe
 XiHgneSpQHPhfJcs5mM42nMg7kI0zq15CHysEjaJqeR1KrF0eYLlrskX66IhE/UXxfRZm5zfisD
 EjqRpwEDrl/GZjIacEMKV4H4Aoobb1wQrSxXtnUZ3KSXaLN6EoKI9yj5m0MCiBwHAiER1wgllAJ
 D9d6+z6EFormCRyf29AFcPHENp3J6266y7pKn48a6omGzAq7L/nLq3UwT+Truc17HMV3Mkzvtnc
 EXvnlN/UzYc4L
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2297da cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=LojKXSyci9O2TspJznUA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Yo_uHqh48cP320as5xLW8aIljRjdqRev
X-Proofpoint-GUID: Yo_uHqh48cP320as5xLW8aIljRjdqRev
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXzOrsSOiz6jrE
 9yFEPRgmJ5jfyZSw4HWKcaUDzM9zYzqjsvJqupIupIc3CklOsCN1OouOwh80MGarn61mPPB6p+M
 UvF3E/9HtHQYUYu1s3JxNu8NGG5g6Xo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX7ZaNWu3Oym19
 H3PW0xEhMUfCG+0NVWA5Uc6kOybKRZEiwPNVQ+salosHZjzJCCfSEqJv2niVsPxPJ9bJy4eh+Ce
 yJL+dBBjp1S6aIIQmy3ImJD/5NZZy7vb7wOTZBIA9oC33Ow4LJpp48HJb0CJsj1orcdNB0LtHmA
 V4LdHMa14snHJHSI/emseNYAOgPrg4TQSwwc3xuQazyIk94e8zTA/M7bh2gffqmuEzlNZIZ7UJY
 rF1QpPZJItbmDxkFP4rW4k7FaIOmSAeo5K4bC9kpAlk5Nle31pwS9wQDObXmXjx9q/H+L6SGoin
 fcRI1dGBDM6nb+46NDg+LnH0ZdlKJpEm8QOEYVHsMA/0H85fdA7P03rm3VfuPH/azFl8z3Xo5JN
 LhPz6pK2sUKryNja1DQL/rPQshGQ2l7mNKvJHCeoqTOgOULnJOF+MxZUrseKDG/X/LkkoHKt+1v
 TV2icFQU9a26JNzuacQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
Document its two Ride reference boards:

 - Seca Ride, built on the GearVM variant of the SoC, where platform
   resources are managed by firmware through SCMI.
 - Seca Ride Embedded, where the operating system controls the same
   resources directly.

As with the Nord SA8797P Ride boards, the board compatibles use the
SA8787P part number. Both use "qcom,seca" as the SoC fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb0000365641e05f2cd94e6c838e5f09887c..7106a35088ee1e1d9610cf90037012323840b204 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1091,6 +1091,12 @@ properties:
               - qcom,sdx75-idp
           - const: qcom,sdx75
 
+      - items:
+          - enum:
+              - qcom,sa8787p-ride
+              - qcom,sa8787p-ride-embedded
+          - const: qcom,seca
+
       - items:
           - enum:
               - oneplus,billie2

-- 
2.47.3

