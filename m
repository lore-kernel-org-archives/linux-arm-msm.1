Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314924;
	b=enVYHgrlOx9u42i+scrRgkGF0sZUVnku4ivc799BoaCrcXu2GkXCa8Scj1vPrskI88WE
	 4NQvcoWBZQ36bcZd059ADeJ+cj4+ez2lOGlMc+Unqh5/9WrfTMgQcnjyn5fpKHuWT+gpV
	 O4RsxMEk86htqwEBHYA/r68GrbbtcqZsLnRycngJfTa+Edv3fc6wUmqadyeZC4sq7Hy5p
	 IUz7NHjczBVVNwyHFAet8d1ic8Bs17orGIInZgnZI0diVDI0NEjIBk3vFNg9Kzhzi7KCN
	 gzdy2CUKez/VLS0rtSzCyiIzrmm+zeOIiIkd9YguNmT9/DaVc2RhfBXJFNmr3RYOeJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=;
	b=gDgTfbWCBxtefOeTW5nHvXc2a8KTwDyWbQOTPU5wbHxTrhYlm/JY4iDe01vg+dWMJcTR
	 FE4S7c3gNCzc00m2af0Xybj0RPBRt8ahPhMjMMPkZfMZpM4fQLfVYzgTxA2bN8qLOq526
	 h1klqVZpUqNd6MLIAAMCRc4hplODopQ3Nb7I+ftWt0/JB/d1IazDXZCWw7yrIma5/LpQ7
	 gyGfC3xz2lz4uOF5oiE/6GfTC/3ai+tzMleFCXrF9HjYauRE2AojAlN+EoQ/R/vEj4k9m
	 1bE8BjJ445GAGfI1KvGJW8oIgFc2aj62C8CHUmTuY+TMq54BxrE/YAk4lE6G8ieLDwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gynpSEJ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Il8PK0v+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C23606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C23606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gynpSEJ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Il8PK0v+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fn7NJ1838939
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:22:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=; b=gynpSEJ6e6cV0v39
	XqH+70bc1daAahJrk/D1dsg6uENdv64Ty20K1x+I6vpQ7iG92xa0Qv5K/W1GaJvj
	fdB6GzaDmWuxyxC1QlA02tMlmN4PA8b4sdMgXKZUHSzfsg9F/KJxducHeOnGbIv6
	THEyqzNIfkJCniGB0QAdmEfCqllG3Wzukc0/0S4lfrNRlBvaoaxjw9p9aNoDdVpn
	YMeqH9+ay7gqzZSPf2D1nk/EHOJm4/BpDqXQnniNXCf6DmRz5wOgTFjvwretcAlm
	n264tCL98Myrmm3ai4TYz7L/1MKiUHawipV7GUPMkv1Rt5osUYGrsnLdxuuT/as9
	VlQlIA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdugef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:22:02 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso19175a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314921; x=1796919721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=;
        b=Il8PK0v+v5nKVlUas0jfB8rj+a+FqxgJxS49G+n/9iDdcnJARQgFEIjrjg6oKG1vR3
         xFnV7VOxxQwpqNyTh6w9oo3htk+/+70Ipw/dTm7/vcw8WvCaJ0c5cmJAIoCqmx2/Vbi0
         xBuJU9c7dhW7uHQ/uM/MW2ttiDt0+n5uY9YdY4yvGOWKiP4pkpam1qT3d/mhLcl1QMw3
         vux5ZtairszoLTagWzyQqQkERkPsC7mtVlev21KRULj8zRtCHoPcK8nEqehfo8qUK0nJ
         pZdvLoW2J4UYRLKT+9To1v8CtOsIWXblT7BzOPnpWMKFL7ZWgZYMFfdf9JeWbdoeRD5h
         dmaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314921; x=1796919721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=;
        b=iej0fWbkYdWkSIKGi9zWpjdv/kBZyFIxyjiTFgOs0C83YjC0ebryFGPsasf9ay867P
         uda4kCtCsriTSdrN8GpDc9yNOH7rs8sjw3xP+mUpfUO2mcThhrXJ9yGaxiZO5rJ0Gw5v
         qybbAvx2lj5chR9+32134/S96nq1EqAr/VtakyVAJL/hfMQsdgpuqnIyAH4whEG1BJKd
         TiQU8RS1DEWgvGUjlJTSRRYtSRW2Mbr0deA/e+Dm8wQCdABnZDhHPpdctSiIXso3TWEk
         vKLoid0spRdyI4VQrRjgVBfPMAalkjLDXArUwnQjtJFFbuwxow8ivuX8BD2SyxtTFLzv
         ZMnQ==
X-Gm-Message-State: APuU4Z/TAzgnGlabfbzBZmz2lxjNrt6zQAfR+/x4t25ewrZp3uOkvcJD
	dCvJIU0GLxk5FPYdl2qnAp1oyWriIcJ0RG7AB3EYQ37LXifB5sxMdrfy2PEqmodYbzX4OZp8HJY
	Z4r0Y2fRdk8ZcQlZUe7w15djceCDjubLsGONlnk3mJ3KNN4XvpeebGQ3Ny9VDDZjSBFWr
X-Gm-Gg: AZFdTZeT3Y7dmUvQsfvgOoSzKTcsxIac8tiPonSK7U1wcGhiPLONY6r0XEPKNwHaD11
	lQcUuUQYrMMcZsCO8VPNNTQcccwFzy4rY9paAfsIt/3d9587AvM8zXmoo9SYbGnkJnwi2vti3Rq
	nKOKY95X/2eSPobC8Qapnmt6m0XIhAZ1ph6xbRtNFYi6f9yJ474W5nK5R7DxYhFIQYavT25a3jl
	8g7cSyh9BsI3urjMfsJFBdTLDZY7q7JmO+biEnwFUqd5/x/xSETgAU92IRzKk7rpT5TKEyK7AeZ
	0uxaQGNBkoiaf7Qng4XbUXbh+P9flCCQSrfpvZfogzXmPImhL2MTdH3NuNlaVevDvBMtWkQvtY7
	nHajo/pjyBEvL4rRg8Pw7Y4xvdBnDpPB9z7nK9QO+tuEaHmjfizVh6vt5EyGC48zobR+BkQOWWW
	yZFTzk
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr48783283637.74.1796314921256;
        Thu, 03 Dec 2026 08:22:01 -0800 (PST)
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr48783250637.74.1796314920701;
        Thu, 03 Dec 2026 08:22:00 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm24180362b3a.8.2026.12.03.08.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:22:00 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:51:49 +0530
Subject: [PATCH v5 1/2] dt-bindings: media: qcom,glymur-camss: Use linear
 CSI ports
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
Message-Id: <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
In-Reply-To: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314910; l=1819;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=edgsMakPbb2qQS1x83HbqTU6wDkcRqrToBAa+4dQ1xw=;
 b=b6nu2BHG7BrJTox9zCMgCfClxKwDN/NgNe6/wsSmIK5VVGcJ/qAu+IQuHTldtuvvqYzU/H0a3
 MBhB4siHt+FAORronTfZyrRvE/eCQEHZ59kF8xnqG2ZNeO76RMW8CAz
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: PDFgdzGApNrwzGEJ6_eEW7zCliNsriqG
X-Proofpoint-GUID: PDFgdzGApNrwzGEJ6_eEW7zCliNsriqG
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b11972a cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=butnsgrUGOw-u3YEFNkA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX2WjYxHm9gr71
 MXoH6iUyGfOE22w8mEddlBPIHs3IA1Mp4XHqqhKrtvwmN4bAhlJRTBaTe4mVIUeoxkj0EquzUmB
 BouKt4VDilE9Qox7LXkhe5itGWrm9iY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX+LMMrBb/0fVB
 jWD2xePdBPiilvfwjgp+Mlyy5K3Hx+2Qpi6GpukRA3Bjps8ZtA+TNENN32aNnK6huz61d/NJgq/
 RtG+8eVHtdTne02rod4P1SyhUq+FNx1Z67C1rG61K55yCw3Rjn3p5ewKm/uB6ydcpb8d1HYNsGV
 Xro2O/htutriQ6K6pz1DqKkymFU3pQ3OUzarptE8sQt14NX+lVIWFFe6f/SpDLEd6WuyDhsZKxG
 BRLyouiIIopOfFK2Ilvk6wZXec+7BGLe2Z3ugh4Is8IUKyQoXRghIFLP5ze+OyKJwpZtw8nFjJN
 0VBI0AebG+ikFQCXiBvw0NDWlK8lDU8Grv6rqlKL8UhwfQvwdi3isN0bfKEQ9mJyGRTRhyysYsW
 XXtaXUanA6Kblscdg/0WjhOrmDMw+b6Wd8KIRPU5qZQEA4Wh6b8QPTqYbmhYJQIiS32etU81RQn
 M2nKmTBmBrdxCbBkt/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030065

Glymur has three CSI2 PHY connections: CSIPHY0, CSIPHY1 and CSIPHY4.
The binding documented CSIPHY4 as port@3 because the initial driver data
reused the X1E80100 CSIPHY table, where entry 3 maps to hardware PHY id 4.

Fix the current v7.4-rc ABI to use linear graph ports 0-2 by replacing
port@3 with port@2 for the third CSI2 PHY connection. The matching
Glymur driver data maps port@2 to hardware PHY id 4.

Fixes: 1e0c8f82d710 ("dt-bindings: media: qcom,glymur-camss: Add Glymur CAMSS")
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
index a0b77edc212319fad69113f3d55ca24f184d4b23..18a38fc4f9025f6b927780f55ed4fab194091c02 100644
--- a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
@@ -109,7 +109,7 @@ properties:
       CSI input ports.
 
     patternProperties:
-      "^port@[0-3]$":
+      "^port@[0-2]$":
         $ref: /schemas/graph.yaml#/$defs/port-base
         unevaluatedProperties: false
 
@@ -288,8 +288,8 @@ examples:
                     };
                 };
 
-                port@3 {
-                    reg = <3>;
+                port@2 {
+                    reg = <2>;
                     camss_csiphy4_ep: endpoint {
                         data-lanes = <1 2 3 4>;
                         remote-endpoint = <&csiphy4_out>;

-- 
2.34.1

