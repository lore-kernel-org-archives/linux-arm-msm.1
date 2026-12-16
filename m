Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407413;
	b=ApBVa7eSK9NCiR3H2URWm2zqJkgAJuB0bbmSIWGvVT/zsHWSgqaalZ0LYO0CGf9c+HVZ
	 k8UNJUPNQEe9hBnRBn/NAIolZcGlNAYGW5OZGIO0PXtyRi0QuxeSkwReyZqqlY1nsfCxo
	 rW2+jMlqYbdH0qirndP1NhSR6409AQmQseFWBsKvHyLpN6TAA78x1kgGDOJptA7PzjwJp
	 sujCNmEzQfwr+2vLX05w/o+Xbhvi5iZiNMlY9iF7YBsH0Px0Eg2V2FC5BwzjPtaQL/h5p
	 H1HTAHaMoZ0W02KJHt8pIaDfhvZIh3NE+7HLj0BWfl+oGP+wspIjSkKUn0V9bKXhu/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=;
	b=PfGeqP9D5W5BDnRnxH5g2sYETVn5B2uQ3i8Nni4cy+IHn5ypSFJarty0V+4uWjjNavU8
	 f8AvqUl+CNWfy4xXgJEVFG1SLu7ZHaFZtV8eUTUDKA1BBGztwqwJ/kALhZCB4VQHLzzxK
	 +n3UPT0bxIhMglSZghDwjXw9ft5+i5SGnus1Kzf0gik2yxNg4wPhy5Lrfpm5YuIFS+ji7
	 dxC2Z2EjEj+NNyrIakzmarYel4vEyenSt1dJW2NhTvVuJCVmB62EhmBqgZlOfvZkJRAJ1
	 M4prRXlffsUXGVlH5uNa1FXWj79vEUoLx+21sd7wflyaDlNOq8rCtshpSbcgdqfirGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+YgShy2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrU0WRls;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1382606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1382606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+YgShy2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrU0WRls
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7lslC1573640
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=; b=n+YgShy2lrXLsUkq
	2kyYsz0YOe9k4W4nSPZaM/RudmJ1uteF/VaRyKBax9pCOescEc1VvKilOYX7rOpu
	p8feOh2N+EEueWTKi+YgPVsgntsM5D0grQ4kD8D5l9xvDHUF7fgsyt4JGmE1wlLW
	mTPsO+Kjgh5RZ+UG4nd0/AwSLTJ+JMJeRTgEeewuUnE0TJHeFCvL3LPFKnVy+pbp
	98WdouE910o2qMg7Wb03BfkZU+VvwPZXsurM68ZSLWqD9Ymv4luhW1qBUmClYJOT
	u+K+qnnC7SztFQOWfZZpQWWkSD8jdzzBXFXZC8rqWhAcA8laGwZHUgRX5x7UnAAT
	kYnbtA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8ummn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:11 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5bc45540eso316730a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407411; x=1798012211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=;
        b=RrU0WRls7QH75IKwJz1q86+f9Wz5hv8Owo9jLCfxaH8yFYsjkX5DgWNzb3xYLROS6j
         iQovHt81wJ/9mO+sYiPHRvUSBtHSGgJOIFVwmBxop7LJHuQYXPxnmoaEkGD1BNUHlPBh
         L0oPLDDLIyLnDORjWzOUyBnCfxixrXFjvhYoR5mggANiURRZwrsj5yeG/6vqBqUj7vuL
         ZMu5lvk33JVtsAW1eX/YiJ9ggKuF+R2l3/gvuueLzwVVM+3FJ5XQ7PAyX6BpF5rcHQG4
         jB21ioqR6bVpfoxk/e2OVNRDVPagASwOXR68KtydVGHoeCeQJI61k7yw3k9X9nJ4Zo3B
         dl4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407411; x=1798012211;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=;
        b=DfkJ/bz7fr92f436rJ57RJ9jaW7B6+laDuezQ1eJ2pKeUv8k9MTjp9wEepJsLVs1IX
         Wy47ywAccHdvEGpkBoPpDazvXAvZWcPzK6eJKjfKyi3S7puJfJMmLq/h9ljjA0IrsLwr
         DWp48hfdVafX1vg4mgDII3TX7smHjcj9MT9+E8FbXg+UgCBMlQtGAZNirJPGtqR6p0PF
         yH6oKO7W/XfIuPhXbeoCEvvxaRjQgoZruf7GWHXMpZob3O/jafjSBgg9H+xrseQZ4+2U
         uRdC3ARhTwIRC/ynynYG1L+W/Krlo+1Tsp4rl6DbPkOl0Yo8d0yYN3xiF3vhGaq7EBNg
         hFZQ==
X-Gm-Message-State: AB4q+uFO/UXdlKU62IBrkfMNBfRTAwGtsRyvOI5gE29hW039nJciuag2
	hfDwjy5fh4eCqwwQZ+oFlNonJxUV905+twj/MwcOUoYAM6Ul9v7OaCbuCwvhndLXv24jgbcjAH/
	7B3ZJk7k+5f3z8SiW1bpPZicv0dKWd/h26ulwlwF92tSPtJnvr3OyJ1GGNEAFnODYbDZa
X-Gm-Gg: AZFdTZcnSP8TAQvKoNVvRcJNy7InZhad916eFcRQNlT/SdvOkKdmRroOHr9HIc/lc2D
	Zwpub3msMnAyWTNLgSbYZE3zV4JfT7ehLqgi2zAFADQKI8mY2t2K3imEyyQYWPFGHTrEB1pL92Z
	HLZiQqbqMvBEbQw3uGz803zjhER6xjk/RoKXE4NKu/M6I+R4UM0+V5ZAPmHWA1+UQFxrf5HwkuW
	eST2SPRzrd0NQ43GHuUjLj5XXZK6wtvG6kMjb1bTbsQvDg45gq+IttBI8wJQ1LIl7+2cphlHuvu
	90Hf/9Uk42x3PfQlq5SIib8DwGbodh5NE0LPYEVJD7LLLWtD+p4dLJkCQ36WBrGc22GBW44npvX
	FVbdl6ApJvBDefmktTT61BW13AF5iJ48w/OqXJ5e2Z32e1VbWqguUCsz/QS1LOTt4nAxH7jjc12
	RfI0ArVQhJ+bEbdl58OS+gnuOtWC0p1JMFVEIbTo3k5G+J88c8Uat5LvPDe1lQQYq8XlZdcHyPu
	BMi/w==
X-Received: by 2002:a17:90b:1646:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b945e35548mr3344620a91.0.1797407410561;
        Tue, 15 Dec 2026 23:50:10 -0800 (PST)
X-Received: by 2002:a17:90b:1646:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b945e35548mr3344581a91.0.1797407409703;
        Tue, 15 Dec 2026 23:50:09 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:09 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 2/7] dt-bindings: arm: qcom: Add SA7255P Ride board
Date: Wed, 16 Dec 2026 13:19:49 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-2-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2242b3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=f00BEeHE8C4t04T4m0UA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: h1FQDsi89--meoUSROZOQ1UgivFuQjas
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXyN3KAhug05Nv
 HJ2xS2iOaiqgkVWqP/pJIIxme/RBNq1qfzp4PGyOI0bYB+8j8BCg7TZx2lk7TK4dteVXo1AIBAc
 iK7eAEsPcYVqw9FvO7pqKCiySVCovJY=
X-Proofpoint-ORIG-GUID: h1FQDsi89--meoUSROZOQ1UgivFuQjas
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX/wgBSaqWPrO2
 vy4zjgslG2b459MLmTruhGFzQM4Lf9DLur9s9pulIHqDye5+Heyoo/q39E2swFOOvVsfD4/bpYy
 5MufxK51hmDuDVmaxP54wXaWuVnA0TQABhkVKnTb1r17WS5KH0z7wmy5FLhmvhSSKiWotlHWCun
 Qscwb5r2oHMtLtRaYYeru8CqgADSe7Xdkia3H6vZ61dpERbncz1jGodtb5giIkHfGflN/3Vfa71
 sKmhiTNER54rI1mbj6wTwLv7/qOSPOd9OwGNTxJ+VMLosTHBRmZRpSyeUUmHqqD73LP+PEOqmyW
 2iG6jlBjDzKhqXPcwFWWM0V5FzfRYRhlEZ9V6A53sxu+L47KJAvtJedywCCoMTAIK7vOvBAJRZS
 uc9LAxfK2lUouP5hDzhAC4GbJYb42Gh1uPZ3B5EuIs7cIHqWkYPc+FswxZiqCe9XWlSQUlmvWAe
 1QxZW61jAZ25TQyRkbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document the SA7255P Ride board. Like the other Monaco boards, it uses
the qcom,qcs8300 SoC compatible.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..21f34e9d2a03 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -500,6 +500,7 @@ properties:
               - qcom,monaco-ac-evk
               - qcom,monaco-evk
               - qcom,qcs8300-ride
+              - qcom,sa7255p-ride
           - const: qcom,qcs8300
 
       - description: Qualcomm Technologies, Inc. Distributed Unit 1000 platform

-- 
2.34.1

