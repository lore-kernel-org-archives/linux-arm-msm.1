Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725435;
	b=QrptEUNvyu4HtIRIdIZzuUrjxoHeily5VMBHu5UmxbiS3GjBlO+zWxueXsSijKD7fWbe
	 VX3vGwo6u98PHqOvYdiiUEDxfBtbZAFrjzYQ+ijUs15WSGInsuhNq/2ZoR1YM4ZzH9lWX
	 qDONYT7zcPjMPbpv6XPVXV90SFi4fNv5jhvzaB+9TKXhTV/ROVrn6LdIOaSm9nf+Z2AgW
	 06tEan7TsbFlEvMuL2ZLKvgMnUr7YKaZNkoUH+L25gC7aYUAIZU/YgVKuy9jZipJ0ymP4
	 Q1UZbXHBBInz1t2THdm2NFAa86ORdjDtK1D6lrT/Ajakgpd+65ppKSwkzjLf9zs2q7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ivZd2e2TbWfCqOM9hkLB9bXl2SBTFef0X7NHcULFYZU=;
	b=0tjKdnSnmRVAUKSHQyw5uuNYscgfBn55xDloq6lSo6mFOqKGDIPuupzFGeclKGhTOliQ
	 MKjM1BbkWa1DR+j2kS6OfVMvTqtOH5HKUK1vyb6iQKgtzeJV0SQa68l0KwLe9aGtqn2cq
	 U8EYhTkfwSR6MCbS/rYGUpGxDSaKPMG60MKP0iiQQKNCQ+HKaBOc5rKit0wPTyl1gAuDP
	 F/HsMyxvLB8G5wOIt+631SJk8B4J8fNrHdo56+FCgg6FqXy+XxSENNkKvqRwrpAd83CSc
	 76Y3RA+knNVU4j7Q1LfaOwhdYSyNUJB/KvK5wl7FF+x51R9aoZBDkbDVregFR0HzLTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mrk2FCeP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeO0vo1G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E2E606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mrk2FCeP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeO0vo1G
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R05S2100393
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:23:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ivZd2e2TbWfCqOM9hkLB9bXl
	2SBTFef0X7NHcULFYZU=; b=Mrk2FCePW5cHKIksE6FG54jY7UixIUWAnqM/MWP/
	F2lYYEb48Ye7BwrFcUQFdK3V96FSnqsNOQMBZToqehCqAYHQPAdWSbvw7RIooP36
	fiTIw9Zb/+RiporaLtpFWoF6cug2jCMi5F6EDLshXQFqLK6NwC0oVPuA9jfFMMiP
	68ZGftWo7ilqjdliLqIPVapMURfP76QiJgZx3n5+IoApDkV9okA799hlhLng78DK
	TnW3izRwrTvpqZKGfX4UT0OvxiDoNAenBXC2hv2IJepAzRQbeqTG8u2ZYAGPgk/O
	NbjceqTuHW/5202B/8EaXBzmrAOvP1PK8B9geAvRIilwzA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gdup-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:23:53 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so786781241.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725432; x=1797330232; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivZd2e2TbWfCqOM9hkLB9bXl2SBTFef0X7NHcULFYZU=;
        b=DeO0vo1GfBjw8u8h7xeTMkuNGdz0BlUwUDntSzgh9PNKmxhOaoYr+7u7E7sW2SxSvE
         8GeBV0IqyFuXn5Hu/bJ5q0gx3GGuuzJx15IJ7l35cZnBTXKvzrIg6pB7Cj8Il47qYamh
         m7KHqvUCoMiiI4OZ10yanHTLffbbm9ioyHLx8eOjxPpQtlB/+2ZXkeDFhrLFF6kptvoX
         g1moEhRwiqImCee/OFk3pKqUESI1NHVC/EKhW7FatyE8CzCL4U/66ZFSHeE1pah2poLz
         6wTB/4BT3T1G5a2Ws0KYSUQotBG8+7LmnJZbE2TF6vIkOV5MGMwuYg4JrCIYRy0Wos/H
         7kwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725432; x=1797330232;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivZd2e2TbWfCqOM9hkLB9bXl2SBTFef0X7NHcULFYZU=;
        b=gR4ug1kTJ2c0+fobW7k4Qj6EQnfYUU7Oxs9Z6ivR7Dycx+58cw8ehZaii8J9fdJqMT
         QyCT088I5dFuUL1X2NNlyFE6GjHKMjfQSIEKTbisC/TMUT95BDm63wRnbe+AuhggiYgL
         mzaJvCQjDTztw+XlSw36WeUxRlVFCLWpjfSFPZwSRVFEkTaYCM3xoLspW6VxeOp2Q+O3
         7EYMh0N57ycJ1BXhppQUc0nPiN//Wmqvvd/U+QdqCgDjLIZC63LKj4PYMDmv9NihfeZk
         VIcDwvfYvEXieyAouzZUT+8DSGDvM414NKfzJJiD8V63x6mrfXRK5Yq83+8Ybnkg+bqq
         0nIA==
X-Forwarded-Encrypted: i=1; AL+hErE3Kh6dTfSptvLh5NsRcG8psbpPThl65f87Dg8AxyaBJYrtaIv00EU/oS8Ve6I7Cb4zuLyRR7Qj4g1/IOQp@vger.kernel.org
X-Gm-Message-State: AB4q+uHH9OjoyQMSQkjBHXLHIgMVs89Z8Z8aaGQ+9dDb9ZEGhS7iH2t3
	VPXlk6HpXVW6StBqWUtGS9+CO1Y26TgZipp99hp4nGIOnoBPeB0iVo8e8OufxkvbQIuIMIXc1wT
	+rVBK2Ez/3vKvOb+lFMqoCLp5qcR33+CLYLeNOlehHKkKwMH3jMhRO9D9dJbtOthMPDTP
X-Gm-Gg: AZFdTZd1AsjuBiNYpVrGRdSonDHs6d+UJDR7T9n6yJuhA4Uh5iYxSRAhN9cNPUwlkFz
	2KOcvxxnoYxRmeJ79peklMJRQDaBWLxfzne6iOSu3JeSO3b0GOsQhq23WPGG5a4mSvLG7l51mCk
	vCSZShaNNb047K1UtTDqQUbHvlE3zDI3tBguBM0co/N9l8juiX5TOzqlkb51+Y5taPWk4Y//ZLc
	cD4lQyfQRCCQM6ZKvuUTvoWrQJqNNG2K5K3CuEYJUeKFhuVEqHDnFIklnLkjQ1cWg/TvzA7Q6a2
	u9rf6evbAb3WM/VbLJ+IaV6chWuv1kA8/cHA2zeEdCoMKRStfc+7J9Le9rg0gjYx8et9yyquVzY
	DqxRZ9zIqPex2G2Pavx2bNjylnKnnvdenuncQocJYXyAaVixOaowwVo3wcS1/
X-Received: by 2002:a05:6102:2921:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7daec7a7c66mr10110947137.19.1796725431943;
        Tue, 08 Dec 2026 02:23:51 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7daec7a7c66mr10110922137.19.1796725431254;
        Tue, 08 Dec 2026 02:23:51 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm28980929f8f.48.2026.12.08.02.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:23:50 -0800 (PST)
Date: Tue, 8 Dec 2026 12:23:49 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: sm8750: Add interconnects to
 camcc
Message-ID: <4kx6jfyrzyqr2fn4igmdw5yvwgq2phj5qcp7bvc44ignovhyv3@flozrx7y7six>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXwGLBvkeMzTzm
 UXKqc8c1GAMqT1xpBk1XDoYAnL0FMUpFEjL0YttI5qY4+pzV12DzTcwbqp4HbcOj9FuVb+t7khu
 1xINlssMACi2QVlJ0tqRxZfDvU2ATk8=
X-Proofpoint-ORIG-GUID: 9MML6ca_3UUJzIR-71CeECBay_7b07ae
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17dab9 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: 9MML6ca_3UUJzIR-71CeECBay_7b07ae
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXy+y2SHgS0cTp
 lPJ8Ci7Ial4y4aYa7XkhQweDuffH4iGr3PuNRxAXY5ozpc8Ey+rnts9UZXy9gk30Wh6+kZ/t0tU
 GscBFCZUuAXzibtZr9kzBqoj9B4Ikv+I7IixouzrpwM+xuEQlmx8PN032wK7CPhaBFK2LMP9u0k
 dpPdT7wWB/7kiQN/XE14DL8Mo7y2z3Tw251LnWg94s3REirWOuZpJ7Fl+my2BtF8rh/2dCcDzA0
 33PBBfhCpjoQHdYwvKEIphOQBr3iTX1w9xuBFyRrJpHPue7AHaMsw6RpXt4G1OV/Zsa3l5mVLfO
 BdfVgY/nv8LeqbYrDjzmSkdLQTjkBIk06fpKa+SBTYa8M4USYiSe4O3173w3kKPFt/XYGzxCXAv
 fjpTL3fknMLfE0AtKXqJzgaK+1qZ1xDL7Lm07UPnsRoTSCnGyARn4v4dmCdw6GO+ZYBowSGyEfd
 MckKe8VfkdigCd1JWdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

On 26-12-03 17:03:37, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
