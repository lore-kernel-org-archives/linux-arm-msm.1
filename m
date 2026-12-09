Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805640;
	b=E0yWpuq5NTeSHj0CY6cHYIqgiQCrRvCxJckWsvW+VKaqmkGl+wXmADuDOgH0DeQIfKQI
	 tOMi5I2/ltZ/ztVXnwDI2zbfh1FowG7ldB0TKC8kMr2rdb4eSImau/CC2wBB0JhrTuHrg
	 w88cTbzL7XgCYi+zeOorUhk+nR4eI8XEQPW/OeqquW33f3rEQ4rtAFnlCux/JbY7JzyFO
	 9fUrpmOoFw571/Kzzn96/hKAqotbQonQ+R04jXRCLAUzyZ60tnZiCyGwP8G51wRW9k7bo
	 S8GgMs4Tu8z6AN0PNhANg8bG1yESOZHkAR8YH19+dS1smIugMzSXHYjGKScOYwFgYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=Q07c79irsgP1ihvUZpCL8GdFAUX3Q9P4bX1wbiUtdCOZgCJKirlmW8ou+4grA6InT7Y2
	 lzl48CddTlgNHgMMAxJiZCtwr+I5ECzgwlXAxgxCq9opfPFVTUEUYlqEOb10ouPeTsJJp
	 xo5MXkXSW47E+xdpg9eKMPYnX41lHveLpzj9pBPR1EG3g4yHT6IsyglZIaWWmjhmm3VtI
	 GlUDPkRfHffHx4XKhYf2JQH3jUI3rE3wDgUHrpwEIwz3JxLnR5tJ9cWhpkvowGoDIBJmK
	 nlaFX0o8i0n81yuMuzEseitWPAybYeqcpWAUvDkBaM8ysjlB/Fx5hhN3MdHKIPM1Q6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jXAhr0oa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOzfLv5l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E20606A33C
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E20606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jXAhr0oa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOzfLv5l
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZmXd1928934
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:40:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=jXAhr0oaKTjDhcV/jCSb3mpRNQ2
	k5dgBrnVPpO2N73acSr4QxLRx2Dttpj2Ba409vSJtb5YIanr6bpR3qxz4oxZ9T4+
	nufVrN2rbiAEdemr20k5xJZvtPqfl/+WTq5zCHauQJuuWGWbJzz5cebACKzeWo+p
	BP9A2IzOtZZQYmS0MEvltjfVANwDqNXUrJ2npSaCsO4v6wRBQp2lVTqc8eEENzJq
	LQ2TJo54ckRP/40oVjLXtGw7Kq2fW5pytwD0NKfOSYJZm95750pyP5MQYscx37Cd
	IB7nl7hCmf8IglpVY+IaHccpwpX/TmVzlz2/Oyp3UVlvn/xHQSQySyiUIZw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgat5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:40:38 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04004edf1so4962825ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805638; x=1797410438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=DOzfLv5loqsGPW9XahitkpRKn+VkjnXW80j/W3SgW8VOq0xtNnlUj6HQITGmGW6z2J
         R0Xjzaly/zpR4fmD++l22FGJRl612W3GDuWXv1+HzWheN57Q4BfNHRMahZD1OV+ulOtO
         Uha9iZxOy3zrtld7P9fyInFIM6ZSxOg+cxNqh/KC+AcJmb+2Xyx3AGhmEqbQDYT/AsAy
         H0sNWWsQlhftV6Ew2OMiNJxCiz0M9kg31Bor97RVrO8xQPiaSPeb0XmD0UxPUATBgfMY
         OB7pk9bHPgOQmVE5ll1vSvswPot+/qdI/gVn6zO2ELrdGf+6kLprNQcMeudzpIbUQqKT
         pQhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805638; x=1797410438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=LWZAcmlq62l528CNeFc+oCmRKcn5oKYAjTe3hkj0kjmiDMJxNV+jyZ0cVh/WYe5ZTb
         tqsKBoHLlIW2Y/LlLCDtOx6KVEgyrdNDKrET7nzDZU6IUgsIAzHG24KTdgJOZowDtHDo
         smksdRI6VF2wE5DkHUcxR3M8T1LLaQj93CMY+Ft1ahEOAYtlH0E9Gj6HpDh0+Jfbxxuc
         ua1iCbTyBII3t7NxDMVD69I2h1ylFpBMklf+c6IYCSwoy0R8RjJX2/HzVpk4amKgpwtM
         fvsYJnL50zvx5zcI9qWQQPnN2MebDN8+vIrpqoSp6KVz1nNoTxxTQHYfkRmLKI4T5qHl
         gNnw==
X-Forwarded-Encrypted: i=1; AL+hErETlXE4MIBdy9U/Is5XnJR/y6iBIqMqEXyZB8Gi5OxOo1QUaLHZ9khPJiBBX/DSG9RWRZ46rWQO71mCoflB@vger.kernel.org
X-Gm-Message-State: AB4q+uEOfbSdG8IeafNESVNCS6TJ7N1yqcmXpVDN1uCiOAP+iri3HSet
	HqmAt/G3iSN2K9fmwkK3N2K270B4L5aApBXXyfXDuCCKzt0MD6bR7dEAx9MS4S3DJH3/oOtigxA
	pi3+9UXpxTq3OCcLFqxE/5+dg7Rck1oCJbQAq2mWglS93+Kw9qSF6kMdOtYPueyONR3j+
X-Gm-Gg: AZFdTZd9jtQx4H2oYxRJWR128WbgsvJfrGndEzc2kPCtXqPpH6YwpRjczGqr0CQ3C+q
	wnrxJ16KkLbl5Tn2ts3VQT1WtEPoIi/RIFbLLUIt5W/4yv6iUhQpFFPhsot8J3Qh9+Lq1bYY7d7
	w/fzAsg7iBRQSfTlIzmOBIYQUKdMrMt9H7L3kc3EGHYukRQVGPc1mrVah2ro0JtlVkFD6RAxOH+
	tzg6r2XYQTHUun5zydDTd5S1m4XhYDhbzuaaDV8Gr8ndw2WbemBdKWNnhqV2XhHsPjScsNeFcqc
	fIbG5oG+9nu0UDnjR4eAhBK043CoyoTyq0wW3eVvtasWv44bHZmYwAWbYZAWvDWnJ10dHab7sm2
	LmGEi3R1z2gVKtDBMl7sbfaHZjle9JOzLGHRA0OMenyGvTWvE5/8KVWwcDxxgZHkBYNwVdYD/98
	R7jXs7rwV9CmQSGqy3EjXwv9QFsNm+H58c
X-Received: by 2002:a17:902:f64d:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f42c3f6da5mr20294345ad.17.1796805638254;
        Wed, 09 Dec 2026 00:40:38 -0800 (PST)
X-Received: by 2002:a17:902:f64d:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f42c3f6da5mr20294195ad.17.1796805637813;
        Wed, 09 Dec 2026 00:40:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm11477205ad.55.2026.12.09.00.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:40:37 -0800 (PST)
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
Subject: [PATCH v5 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Wed,  9 Dec 2026 16:40:14 +0800
Message-ID: <20261209084023.534529-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
References: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 9yRjMvxBkYzPMVRVvcI3YI47GLtSwTE1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX/ATbwz0oMkky
 MpyQK0vc79FGsWqXzI157HMnsBuQ2lNIGQfbt+J5CvD6pqFSjOQbQerAZfa1z3fv+82ZfBz9reA
 3MPyhaKTNjw2xMSoLH1R1i0VL4ukVOAosjzUtv4VGHfNYyYi+9tOUetrXk/v7HdAY/2aO9FEVzz
 ReaSuf4vH4pmFxyXt6gEP5Dp1ggGxJCJxH8r77H6/84Pu3TSecCOe8mT1TjM2/rY+QuDoWMtnfH
 uyseUhlp0qv4TS0W8lY4hvF+P82in8BlteRvtkg5HDJitly5OEIMNUuS7ZNyYX/e/ZLn1WGJcBF
 tGCz5CamUnM4HnQWNv2Hfqyrlw5YW7MDa1Jl3u3UtFt9ue4Mcez2PG7MntHvtYJBT3aXLwFspB9
 jwkrG6K3Re4+i/6v6zNfu7eap+wz4T7lMuFqfB0dkYWX8URMpdeAJoh0Jbr+46pr8TpFRD1hsuv
 rYAc80UWrqnaCfIhOBA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b191406 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 9yRjMvxBkYzPMVRVvcI3YI47GLtSwTE1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXz29o6m+jjuJ1
 y39dj7V7n8vixZIC9PSMJS6K8DVH6HhbHFD3oDKQhBYqs/yVotohJQ/Y/66q0vTDQScPFsPVw6K
 DsDDSEHxpYZ7WAszErVXV2mnhki2pl8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030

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

