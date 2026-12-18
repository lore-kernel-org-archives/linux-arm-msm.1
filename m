Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582358;
	b=XwAd7l3AdUU7CLqDBge69r8ZdQ5h8lhapSHwrfitXQhwuYM+GRGuVAk19reEJgskgWLr
	 7OdbHk6hTSx7pRT4Nh1V2T5LvhgF4yCsuqRo1UoTeuiu7MqlSGEmSsnNoL0jr6bRWiKhj
	 X1juHRQKaBfuq5H1PQzEBDOGiHCACKJjdiUpP2Qtjs1MXzX3fturnVa5VPHkV/cyebLk9
	 ZeVC8bII4HfllbHpt/LpPXbdLj7QCjBbh66sZENxUbEzU0d71VSIpurBa7YtE+V2RDZZ5
	 x+FISxPuc99cZPHunR03qoEokb4KtmOKU5Sa5FW5OFbKSpKfct7LJgFYuGj86IEq+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=bSCtdY4mOGchUswA7Wu3cWTB52ASyyRDAKTyN8r+Q7Zh7DXQRmY7000CWekQY1sWVzb7
	 UzoZprajYVXmLbi1HhqjhLtu/9t2nAy5GwLfXYYdV4yTL7s6AwjEIFsAXWCyYoN3DTe+Q
	 6y23izZbJIAvuY6m5Z+Ya/6hQEFJtR9RIxuJ39pcaoXwwclN/Z1JmA6wSQJM609dkk5po
	 S+iMyhAEnkZH6bKP1ylbIylAaXRBESVa7pJ3BBmsr1xNFg4ZChAmMYquG5uiaUAuiPK3x
	 hnK0DLXUgh+dVqTtYZhzAcS+QsabRMSsOKpzZ+/Rvc1nqedxSwiRG/IyxHYtsxnyaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNRmXiI5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxTXwwL4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5619606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5619606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNRmXiI5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxTXwwL4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8EA1844802
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:25:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=UNRmXiI5MJ8JIPudVzZMpkJInqL
	a9HeqjIK18MVpthynd6c/840NgQkWzKwjVoWqaCR7ZqnkYF9D1yG+NJAZ492lfyq
	xzmVNN6dp7TYIfMlHtjYfukNQeAPyqRib5nehtCYnHGxKd2KyvWKa7+RNBeF/SCQ
	i8lpJNhanjtaKMHGiHFjhyQ6dWUd/9g29mg1KutpDJ/yPbi1XR1QPSVVz/gwVkYy
	TS8+PYD3oV+KaJp6MefVnx/7jt5TPuF/hK7qq4R+SQDIhaL+uA08m8XXe2ZN/2mZ
	B2XS2AD306vGeBZnUiBZw9CrvvdZdZspunKTreYLFkeCF71Lr2L3VcSdZsA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0gmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:25:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso4028982eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582356; x=1798187156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=GxTXwwL47ffbN7jAobejzGCwl7AIovEZXCIVRvKiAx3n7VV/fL27B5ZDCUEtU4gLil
         ykC6miDgzKlYi809IDmwBepfoi93qsMPo4h8DVwJVWWyFqxR6QJnRUwpXeduyAzaaSaU
         cYBOaKYBgVFnfX3KQfy6IbdiBhr2CxGAVGTp/qxOCD9wb0J5CrhMvZlcQelEARG1MeLk
         4o1JK5s85JL9j8rDoASuGzokVreM1WBinD2a8Wi8ti9r84TL+6tC/q1PcaY5icMMxtpR
         31GvyDN8eTVPncOFtTUsq8R4EbuPtFygCjLAXqn5xLywBcclPv7CIigrdzBdSliaMoA5
         jkGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582356; x=1798187156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=SwPnwNgqSg6xkxH+bSF39m0gITqUZZW3Nb5jadcQ4wq5OFfIacrK09YT9737pHILmT
         scPNcEhARAWHoVwjsZ55vESXnW0V7jvMjD53eLEjXi3Ue9bO0BWh3Y1e67lL4kOlYi3q
         XiRmhw6DQzLI4NIIT05tawtFr2Yu2lAvNWbHhqi8ciWjLERItKZ1hLEsUyzGKJ7sI4Cg
         4fb349VQ0KT9vPl9Nv1XLyYA2oRBGnAxeM9R/7Js8DSOVqMuULuQ6mJZiy/gBD/dDz5s
         6YDfIm/q1GapTdUAS8mXOYZyLWXRH7aeDHJhWPgMZSCQW9XHCZi3Yws+4ix413xq+DVt
         L42A==
X-Forwarded-Encrypted: i=1; AL+hErG29txrobpFjA25wbiK6X8YSLUsSZ8JHOR/e0dRwQA/Jq9Rin25UE+9fMJHFzmbogxUkACGe0iBXr8oTeeJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEOaiV7/ivhX4pkBaeJfjFUh8xKVb3qIZpzcdaUKflHMvZwc++d
	vVT5RmmpCF8YbyTkhIcIS5MkS5scrDFJe1yQwJ9GShExxO6JclmXOMhCjqUq+VFiTYacKdTc/aj
	PubdalA3VUYUeBtuXU0UTSQA6b7QKlsGBATk9SnJZv1YHac3E3KS9+kpYNvuh/XQH9xv+
X-Gm-Gg: AZFdTZdfNNzD/+D0imbQ+7VqkMHBK1B5a3X9BAaSSSPKM2gAzWFr3LHbyWOa2ZX/8JY
	U4TGeb3G7nwRe9I/fzLRduQx1uGi2UFWhiCM9YtbrCkSfUciPijb+yJrMlL4lqKS4t9WzVhn3Ss
	XiehgCRhVbzRCrnJJVm2+riEDD8jLXx/V10cSm0adVFkW2WIqoVV/KlKFDZ0f6R+gc2oK2lIFSI
	C4KsDPsU5RXxIExC0w1T4xOqeL4NvJVf/AK4zI081t+FDxIwjmKXTCQ8GZ9uhjxq2bWT8ibHIjK
	qumpSMVej/crBgAwGBIgxb9L9kxoAL655YhEjOxD+7KhiwkNLMNvQQLIzErBW+Ov5leO9Q1UlVP
	PUadv6wCfOFxxd3eSLUXOtlZakPvQRS/khDMMk71bcYe19XBB3L16QjBzKaMsRn5tKQJRU+ph8Y
	6m0ZdB6YNJmtPzEds6bEyjSs3Lxfp77JgoXx/IykSPmI4=
X-Received: by 2002:a05:7300:a484:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38a725c8abamr6160175eec.16.1797582355669;
        Fri, 18 Dec 2026 00:25:55 -0800 (PST)
X-Received: by 2002:a05:7300:a484:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38a725c8abamr6160157eec.16.1797582355080;
        Fri, 18 Dec 2026 00:25:55 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm29267944eec.22.2026.12.18.00.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:25:54 -0800 (PST)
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
Subject: [PATCH v8 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Fri, 18 Dec 2026 16:25:26 +0800
Message-ID: <20261218082531.536405-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
References: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: FXeC0sF8-9Ggoyh3gPn1EIOZBGvYqVVV
X-Proofpoint-ORIG-GUID: FXeC0sF8-9Ggoyh3gPn1EIOZBGvYqVVV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0KrElu0C/gOl
 gChoIgyZ5JI37vyTagm2XPu4bocITgITzkcie19q6kgcgxAHfNkNcWHtDKqwJfm1DLAlwtFbO5s
 H54pEl0na3m74bkzsdLSVCkJQtVzevIvPMDw6xZrejzy/GAWZuV5DKc3SsmqzBZAkBKb2wgSACd
 KH16Ar6jAstdR6GXnrVXvH9WJh20iBoP0pwyYsEAvaB1mPXwUQAOBLEzJEpQVW8qPNoSp/NGEwi
 J/TwpMZarR3CWe8QbFZ9qMYrtPnFFQLzqKPJJfnaTHBdzhxvdah0NEyi1MCR9snE3b4ZJViKe0x
 7WrJB+QUbgK/lOikXTUyiutzG03buEE1Hm2sYRnldPk+IB24bB8fsIGXWQmIi2p/we8mEVq6uXF
 M+FEE4aS1PKcGK7sfoNDv94WCPH06yNzoXlvg5y4RdFXVPszN9H3cMZFHGUVxXd0zQu7GUqN1WH
 a3gjVZNwnPYoDsQeiRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX+qzs0DdEY0AC
 XWxDCz4wzcSAvtP0wMLWrKQ/0DeciGcOnlrRRzN5OlfeGR1rr61yVsWxloufGcfxVOUY+uUK1AV
 h5PGIhsaDAfxebqUKdAxiHbCMzuBJI8=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24ee14 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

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

