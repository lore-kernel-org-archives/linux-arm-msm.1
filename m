Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328003;
	b=YaQ2rXJqv653t9Lm7BqVPcvj0s8fQKBebS9YcxT4aWxv3b3EnFW9qr3isRJnexFj8dco
	 fJB9ToY2XiuWgkVORr/tudRxheq7BquybaUg5O4nlLqk7T0Jwnji3Zg/lTcyxcAO4zlgA
	 xthRI5OqH+3dH26Y/w2KPzxX+wgxRyOmu8qTXEF7mA1Uvl60BJVsoErNHu8FxTU/S7SxQ
	 ahWlQTDepWxkHl/c2xgnQU8yIjERz0I2KHxn0be/HcVxAP6K2AJVmBGA5jWrZ1k/sPtj1
	 raCYcIq5mSe3AlWxUhTQwAyWcdQa0D1oWj+RHgVb8uNmFkst4iuaF2dyDT+WJrzmO4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
	b=oepHW+uZf5WIOUjRzyU+G7CwycISAIXZKFZ8nQnwLx2EY97FBfbv3Yky9NzORFpMIWi6
	 6e9O/Oav0DZzabfMQX54JX01jkBVLUYuXyg57l1xL4XUvYpXt4UzRmxtTdZgoi8Lc3fxu
	 LWXuBXG4vwnqJ76NqFh7Hbpn2CO/7aqLi/ny5WJuxNexPMVrX7o7PUOzr9IsbpQ1cSa61
	 wJ99NhLfeUltvoyVrQ+bXI9TxAFQPsFmBEVJdy1HRyzUFhjSREvkbtTyPvVv+ete2Yprr
	 xoWOJhvAmab1Vhf488Ys5LjHAYNrVKKA0gONjZnNDu4bDWw751/UmQOxsF4+OGPmsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckFtawoM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CC3606A69C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CC3606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckFtawoM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8wFDS3215821
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=; b=Rq7toguDPtAOJZP1
	ZCaWu9uwOxQbRMJ2QPG9X1ORGxy4BDqz2K6M9jUrzBkozJ9yJai2/otiWzd+eCc6
	xd/Kw2MawyX1mGIT2pl+fsRa0mpCD7Y2N/GcqHVGDCWxey5xmaxKW8nnI8SFq4Pl
	pSrcvhNR3baRU7KN2VjuxE5q9e6Pb3leZ+dUjSGtypb2B5zCLkDEtMVbY2IxaGaW
	KetbOfB3HFyXYtv/xOT7wQkXD5+nCWedVE5t2cWj1XhOW9WUXwMZyTeN+NV6HCWH
	DFgSp2HS3bCVnKusoK/T1pODwfP+0/d1qv3VyblMsn5UlkFYkKWi4Ji3U0kPhcZI
	eEnOPg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtjb0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1373551cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328001; x=1797932801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=ckFtawoMKfRQ5BsbOOPduiCFfrmmgoxQAc0IApkA7/2xYxJYw8L/uk6+fqzQLJBKD6
         HcYDCkkM70uqfJCOfyMnlnB8s5tSRCZTyp9u4O4X4FRJZmUQ9IE091ZF4fbz1mPdVqO6
         D4n3Vza6i6NxKD1SbDmL5Rm8LoMTtzMSg5q4IxZxTcA/YLpGnG4WFRKyHPObzxFyUj72
         5PjKaN0bChMpjb5Y85SaXX6nooSmfBmsUU1KJT3ywQ3T+FD557IfShikI9NsSdhlgfcX
         MlJkmlfQIKhYiFtjh6ke8IhXjdHasHQyky0fLSGZOeGZviXNj+gmWReLZ50QztiJ2O/L
         UiCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328001; x=1797932801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=Gi6oMsAJtDkoE9opRtvwNQ2a1pMfANh8WXd1g6wNs1WySn2U7vDz6NNS0p2UH+oDoJ
         wqmO8fRfnbJY1tbyUeQPzhsdiPSg7Aim3YtySvWFme23vUtNX6ZhMBKe0E5yIvb0ZW2S
         jJkJXTCq6yxDwNTjDQywVIqhEFSJ0wmhGUVBwA0+nkwbKRHhfmftcGbTpi4/izJyPSkI
         2kYctDLrxHBKloUfhs8qMBLBuMi6jajaZqg6UT77ITb8bc4BhSuAA6q+i7gcr1W1rV1w
         T3hJwMq8RpVjGoPftLdLdkczRa9ARiJ2++IcaeBYJhNkWbnw63fUhuieL1fK0DUs383A
         DFOQ==
X-Forwarded-Encrypted: i=1; AL+hErFv2C+zZMnRETXquXAnnX7wUPQei6JlrUBD5noBeRgnU2rtM/DPXrgSlujFmkTABmFjKS/ES+M9ap8gg5De@vger.kernel.org
X-Gm-Message-State: APuU4Z+947eQhfNPF5ht0osBTkl7QPeq3/Z9SpChO2Qbztg6MQDS4Yi+
	4h/1D2wli03/UAxbdUyF9emmbHK9xUItpZIbbfny6+Mapklcd9LWx5fd53iT/KUSU076neGFr9q
	3fnpyrQHICwk03pYY6hAH0Ha03v5NCYr5w4FoHHCwlvQWO9n97G/pei/DZuAWChKLoV5c
X-Gm-Gg: AZFdTZesTSt+8ArE9NLEM41Ufq7uKRj098752Xk+jJ8N25+2ogzVpEzgEUMh+8DPqrv
	UJP2SKbT8eQiN1nzGQIsHxVAwlTQ4UDbWpUXI+GiXyaXjhJI7fWCn755myr+mlSTWmq9Ev2/Rxx
	iz/kVnTNHdZ5l/riyOkVJAjqQvlvz1dp0GBUXqdy/kYmXioNGOaAXTZwjjsEqnsOo5RC4lQVldI
	aTneAbZu2vKscQMFdmj4Q9WnHwWl5lFo89yZc0bvXt0/QYFeH6GcJFBE/3l7rL+Xa6sufxx4bC+
	O3xvvW9JsIwA5csVuISMN5m1t+tH+UCy7LRANBqHLCgb3E4pAFqt5vC/SNSfRQeDpCN/OWhBKol
	ajmV18geuwwKtSF+JvxUr9/pF6fZyWPNwuJ5crkwKbLr59UHnSCWW8HtPIkavRHxsrQGB1NM=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052971cf.0.1797328001485;
        Tue, 15 Dec 2026 01:46:41 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052501cf.0.1797328000894;
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39857966b.7.2026.12.15.01.46.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Message-ID: <3b40bb93-e3b6-407c-afcb-b6b12fa3773c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:35 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXyxONGSKSLKoH
 6A0ZpkCAGsHqUdi30nP4LI/wLzcpGhV5ejv6V0artHnepJr+NMu8Nzli4KQvAiJXh1St3Yp1QWB
 4tCzKa6dlNXVWTz1AqThy8WZunMm8qI=
X-Proofpoint-ORIG-GUID: BGUrax4tUICY6di3p2PHrCZbXuGrx4pE
X-Proofpoint-GUID: BGUrax4tUICY6di3p2PHrCZbXuGrx4pE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX1VrCVP8x1STi
 TO0N3/nEHcQyJeTeN6lno3quzg0+af4Aq2aP0MrilJD7XmEPZJkU1cB2hZNDeN0Jii/I1UvJOnC
 rgFJReszk9ehO4bf/FXeVWWopdvUlSYaLqmNMuHwWWUgFc/1f7j0L/HQGA4iNvJ9VetB6ohwOXZ
 pgGeCHfsLpBLtd1Kd3umHX9HN05vLjb0lR3QHJKrvHOqUlFhvyAWOX3pJ8RlPbaMGpVZuzeyjFI
 1+MYr/Mi7BoejmVmOEIQGPY8AEVY2whJFv5C0i6AoeWaE4IP9HRv6DjgQCKKd3CnGeG8ZMScH67
 A0tj+WtzRPue3fHCMZ/WesQU37BeNM9ivoCTsXTLx4zAZ8iM2xKOi0vY65ztxWkQL17N1Oerxpy
 gs8d3xB93zgXpg7len1zwld/9ghbnUxyKehH6P75vN55qf6LR6duZ51m5YLbU4ZMQnHWUDET9uM
 nA3EcrLG2hTDrdtphhQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210c82 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=OuZLqq7tAAAA:8 a=S0lA9zPEKkImxuqWPN4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
[...]

> +		usb_hs_phy: phy@6c000 {
> +			compatible = "qcom,usb-hs-28nm-femtophy";
> +			reg = <0x0006c000 0x200>;
> +			#phy-cells = <0>;
> +			clocks = <&xo_board>,

This should be the RPM XO

Konrad
