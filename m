Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140083;
	b=zhxmDUF+zwKBHXqGPRMR6hA5M0Q/+qn81gZsvS0xF8DMdKg/Bj+1hzBPLQPe4ePkBnKY
	 fjQmr66VH8JZ3pu06YdXphXwdBKtTZKNznc/Bk4f/wq6niEybHiC4FKRFK5YT6OX4DDhl
	 r9eGKgr1YVpX0fZ0Zp4N5VqkGENXc2sVvwQ5Ggrl5cZ84R8ZQ20wQbbKpEF6S72QMvj5I
	 savphSjvrvZw+KZN462clOzs7JJwvMZxS/sS0LcLefgJRQxxZa6AoYRqg7jKiFNyRyEi6
	 k2SCmxMqAcV/6LNFw7AaEGrjFStdrROEgvlKjlOOgYWWkWkpwX9BzcrcMnR1cTNYC2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OGiw4vPTh24msrxI13BIFLte4gAcg4neBvZuL63tMdY=;
	b=IBApCs56D9oTaam5Fibl05W4u4/Ru1f6l93ds8hXg71prTmoQlM8cDkURwlRU3zZlPwP
	 vIwCmjWHA1rHqEWNHAZkh600wlQJRIlg8tQ0tjaA/W+d1GzRNmsNyocFZmYxuN/yEAMe7
	 q0tYFDv5vMASUBC2dZgt2xfxsS8dDhzV2MkgMTYGOZH738tf9rEdPnnTgPffg0ZpK6JzA
	 v99z+V3JNEWMZHYlg0wQB1N2a7X7dH00O0qxEworKtkL2N106cU8hwqs6HjcSHDA3ZnGr
	 3IDSW/Q0NUeGqkxsZJ0UufhkFNuwgru41+u3tgEzZ/rlw7VkEkQlPReiEM4sa+BaQ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpgGC84T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3E9ECOf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90943606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90943606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpgGC84T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3E9ECOf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mSj1575206
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:48:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OGiw4vPTh24msrxI13BIFLte4gAcg4neBvZuL63tMdY=; b=mpgGC84T+Av6GYsy
	C44/ZNVLezfpLiFEYgQidMRq25x+aYifZkqV1mAfrnl9M8BOhWUJPKP2kHOhvlPj
	T0ZuKtEvPezUW0TIX6u4uv96ro6kb7e9pq4y3sB7smG5eC9BHSQ44qZzHUVwaZAW
	VWjpmmxmzKzyh4mxcpkXubK2UiPWBu2iDanCeWTumlToi2FeU+Q5gBClsMwjqywH
	gxkGvP6KsRYVIUzb/YGpOH2EPdqKk4CxNKHPBTTu5OK0KDXeH7eU9TjBNtULuDSm
	L7Ev+2n68r/fpW0hAee4Sy7Glc0M7mIX2mS7dBstCniMBajxOaibaHARz+8Fxw+W
	sTiMSA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa2266j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:48:01 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fcso325597985a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140081; x=1796744881; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGiw4vPTh24msrxI13BIFLte4gAcg4neBvZuL63tMdY=;
        b=C3E9ECOf0ziT3/x3LsDflvJ22ULHcEDvSLhOyPK4jnztINISD6VPyIZVQ7A9VG7cQd
         4GzBNjDoZAE47km0k4wp2mU1Xb3+Ge6nb6niVn9G0sTlGMvXIpfeOdK2NzZ/VPwx5bWE
         hNAWmof/MfxLqDxaxaS6BkjSdwMInwcEwU8bKT7K/jNLoKJjDSVPopTPIwRPgwCDLCOW
         zoJgq8fxmWK/hA0lfprxp6BxLAniUODXtFHM9H2X8RrpkPq7UOs+dr5IfjM8Pqf67AXD
         ecNFSEK2zFmUytTG4fBUEbHGDqJj614HGtvItk6LCQqpBdlVgMJLp2P8yDrYWucdormy
         IsNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140081; x=1796744881;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGiw4vPTh24msrxI13BIFLte4gAcg4neBvZuL63tMdY=;
        b=jL8YQ+5A4n1n8i+A4sN0gEAi0eUU9V7p+bhKT/u2bjWhVI8T7hEn8RrjEvHZZ9WBds
         6k4oDpQTtKWn3jth/OxRVpO5sHbkl1uU4oLcgu2d/ucKulkxqz+xZZFULGA02pJWI9lb
         hhOiIXrMmb27XPP224Ke8bjw0Jav36l9LIuusYb/OjNcCyjutYBgS/izmXiknk0snaV+
         dt65ipjvmXp7yk9qg74M46XThlK1vioeEPXlhV5913YsqfC9ehlQdlaR20GlfKbIq9gV
         sUSgXwNDNO/XBauzFQQBXbAdBIwVXsaPPkqDaxOjzeK+aFyHY+V0ShFsJeELDySpPem6
         jOZw==
X-Gm-Message-State: APuU4Z8sv8ccWzhRZA9Kb/+1RVTTjZSuaouwGifQjE4awDl/AiMAl1Xz
	n4v+R4t9L0BZ3qIO2uuu0boAr3B2msD4EKUBXO/VPipovS+cZGUyd03BchniO4i7PWX92dOdohg
	JiOCJX3CTlzbHYCpz3ORPHPBRYQxfl3xznhLnIjXezNHd+WlL1SsT0WlT7DwnGP/j3Tuh
X-Gm-Gg: AZFdTZfQ4VOPuH+h1iOFiAfHVZ32QAZ2bkTiFJPoeyK2O5jpAFGwKRq/qph4ftYqnRI
	1CqVzZFJHVfQ5505gKVxAUhoA6y+mWQIiqx1HKEL7NmN6eqywqFA6ZFfub14tCN7LVAfEk6nudp
	MIrbYmMgSC9sV0xFnhFiRUi9AuaElyFk109Kt/AwGiMm73v2aJ4T3ZOZ9QyIA0RP/9TOHLVxzYJ
	olkaTAZCfo5Nl+z3Kn0sWOFLeh8XRS5dSpykqPGqPL8mAuaHN0lWpae2fVR8M9nfUIU10oyujUw
	+4VYzKofm0V68RJ4VAH+CbmMz4+XcEf+KBo2tNW1kpj1pRKQOaeD1yQXuWVsj3e9L0jSQ/2P8ML
	8UcQv1DFHI/t7Cxq5Dt53jj7OzsbwODzLmx/wby8avamnHxV4/X/t+6dvXBDMqE2UlJGZ/ITMB6
	+3O3LfshAny1PW9rpGpDv2PcDOyO7mtBIWCAfL3YBpN8yXjVTgsFLivFeTUjvSFU0=
X-Received: by 2002:a05:620a:2803:b0:949:6e15:e1d7 with SMTP id af79cd13be357-949ba96f2c2mr6467253385a.25.1796140081068;
        Tue, 01 Dec 2026 07:48:01 -0800 (PST)
X-Received: by 2002:a05:620a:2803:b0:949:6e15:e1d7 with SMTP id af79cd13be357-949ba96f2c2mr6467247885a.25.1796140080561;
        Tue, 01 Dec 2026 07:48:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:47:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:52 +0100
Subject: [PATCH 2/7] dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent
 gpio70 from pins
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-2-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1103;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=2Uwwn2FOJWf0F6dBNtwdZuxaczUthYqnzUOYBjmqydk=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwp6iLIkA/FOA6BZNXYtJqr74iED0kSSeW3s
 RUYg5Nd+S6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKQAKCRAFnS7L/zaE
 w7/qD/9QHxR2KItaQ52UBkyUG6LHznt4Xpkmk874p5ErvmtdY1Y+HjdR9F9KQUhq0YdDpZ52jvp
 aiW/ECL1TVqz4GwmsQgBWXNHkIE0FRPK6ENiZFiH2G02FX0sHDesODBf975suGMZ+Fw7eadXo6L
 Ew/QkwVilMXvVKhOSqg8y5vhs8d+X7wqTEvPKfbmX42hdAVeaK0C9hVqwxzqY3PBznWNfw0wzew
 fakLaTwVYlENk5Haal2mYpRJqPPXUWDEo+QZfi4nK3SgePmu6dZaTTrXBqTQdAY/5nayKoFLHy1
 LOA6xQ1bSxrHA9kp94EiuReiOGWircKqgcaCOj+aPNuMTbxD+6y29AXzgNK7FcGLDof/XsoVSrh
 /vIb4FZr4wER+LuXVzmCpjqD5ytxsyenVA9lqj69bQ931Yy4tA2X71LZC//oOP+oV3unxZG8omp
 dt2w8Ig6vE7dSkpYVhbeqkR/6NVCGPkQj7sItUH+/O5F3FVon7F7no+FT9/DO8+25U0GeVWBkEj
 wE8eYGUiDwVbmn1zaWJwP8aXVcWbiWF+6GVEWR4IzcmAYtC/uGllao8BFSlIjLF/7URD/q32Py4
 Nafi1LMhgGweXz7K40aTdBnUP6cjthxEPCxaPX50192bPSGmHni2pGfk91BjKYSBfqDao8wlWdx
 MNCwvMk1ly5iLNw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0eec31 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=GBjOM8RHf4mUdXw0OMEA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: KsjF7vJc8SLYwAh8Ads0aOe4r6-necNc
X-Proofpoint-ORIG-GUID: KsjF7vJc8SLYwAh8Ads0aOe4r6-necNc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX6vr2/SY5yCo4
 L80CfQxjotXQYU9F/b+xht8En7wyHXEy3iOo2fIc1mFgms0TsmFNcgMKXLuLtASIvdMl8WRoa74
 RJgPz5AfFfPOkfIDf9TXrtri8LO0P+g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX1dR8Ghorvv5B
 qLDPRm5zOG6HrZgHCA59P1i4XpUF1sW+LCh1OZo06Q1zeaeBp7aeSqAFbX00hfXVF/rkYDuaybY
 blCMsTTn+0FaxR+dY/7XmiJwqKx72Le1HmLjgN4HWYVjxImV58tV3vCxKnc2HkFL92WOYKfkYoU
 jU1+ALjy3iQS1mRMFBUBK4l3tqGsEKeZkQI2+3Ycr6JIspkMmf+r/OU21yMSBQRg7oLa0PZ8NIl
 or37XIM7zmGBjly2JH2y8xY6HJzEjI5JbH6en5qT8GA4HFGaqY3v0dI2a9q4q4c4Bquivc+eUyU
 KKVrjGE8uIPvAm5PoR2pgsandWIxFFtbD5QphhM7E0vYHVJ/KESwhfSuEx7G/0WlMesW7wxaQwz
 ptRE0JKFzSAR4ekNQdXxGMgUAQd5hBMAaWf6zBHxfJkMwENnnO0jm6/yd8G1UIWNJmgNeGtYMNZ
 57COFS69sR0Dqp4oqhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

The IPQ8074 TLMM has 70 GPIOs (0 to 69) but the pins pattern also accepts
gpio70. Limit the pattern to gpio69.

Fixes: a4c54f830da8 ("dt-bindings: pinctrl: qcom,ipq8074: convert to dtschema")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml
index 40def3ac3bf711f2ba25f30de20f8e5bb48942da..7bb8f095ed6b8a03392b8883bad8f618fc551d3b 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml
@@ -54,7 +54,7 @@ $defs:
           List of gpio pins affected by the properties specified in this
           subnode.
         items:
-          pattern: "^gpio([0-9]|[1-6][0-9]|70)$"
+          pattern: "^gpio([0-9]|[1-6][0-9])$"
         minItems: 1
         maxItems: 36
 

-- 
2.47.3

