Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951215;
	b=bl/WvO2WM2u8qiM8vEU2jw5n2h1JX7RFwuBfd5NuyBglP67wgkJ+xuIQwNmRnz4PRNoC
	 KTD1qpU+B9x+W57jRZGpdmg14OfgsiA/ch4U+JK6WLvPf+Gu5whIskv/GwjMYVOWs5fwM
	 eIDS0Xqw8qUzP4kAD14C0XfSuz/b3ecYaJPNK+Ac4FgXT0ikMD3uN9GKS0zsuTGkvrwgr
	 xcgNU5VQayALbdOlM7ex083l9RB8QJRGQ04hfzbEd4S7ly4F3uw5vt7dvBG38+RjyC38H
	 Lfqh2UpuMLZ+CYYx6hDcRptyMnjfCb2Qm6OVXq6dR143jUZwAXK0jb/wL6TN7u3ITDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
	b=fdSSzpcE9WfFAnRIkJBrVGPIudD/86FI6MMvG0x4pdgvIhzlNTrUWNRi7Sq64JUCRyib
	 GdG1iwCLraaJJ3OaKYbBa6W1AWG9qKerm6G9SHypJ6iCkpMCHDegL6xiQm9Yyztd92EbR
	 V+PWQjuOyba2hdXFn2To9em9VRJHQVC/0lV0gQZv4NM5Jmv7ea6rWNmCDxnLsQICozAbM
	 tohow8wAHsCN2OvDawdoYrJ+dA9WLSPsx48qsGbdwzkhnjD29dE15+3hxbt3lj/7fh6X+
	 fLUXu0LyWl8pYgdyFIYpAT9I4BWiCFXodixf3HYcJfmf69737/9HeYVkP6lnWLeM5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAZ5YdHo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D1A606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAZ5YdHo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELQEu2665043
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tuvlMJs6APm6eJWNh6dqYduw
	HHku7MR9K63QZGqdbnA=; b=T50sZ8qK3ICdv2NttM3vSp4CpNFvvJszV8lEI6e5
	DitHt1F1bDN38LC/+iNDufkMaoWA6PpRDbLEP1QxGrvDMkyapQdHXfdCJLpQf2Sy
	c/AxwFhZNoeG0Qlly0o9/nlFkkGUWCZXIv4b6xJVbdO2yQ5+ccOr2SA2y5JQvg7D
	rgEVWIhYncyPCfjyoM7gAn6OusgEf1FFvg1uy/1osdAxHfBHgQkNS5AkFpB4ceOD
	gMZxwNbI7Abqaj88pyLKxIvk0+l6zWrZdKkRo4T9NrcIBW0waw5+c9eeLghBhYje
	KX0nSbE+cRiuFxsEurgJ2GwznyZ9QkxS/FdVhxE5dd0lBg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr308nku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:53:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-952cd9b0194so166667285a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951214; x=1798556014; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=KAZ5YdHoSJbbp13hCBrcud4/UJlBH2u8MYsWB2W1jCJ66eDhSkgp1v5mp/ALbEaXog
         MNAVe1lIY6iRIGmGd4Rjw1p0NYyEtB4eDO707MnIo9M6BvzT3OIQ5JBOeH2cyIxlfxmB
         R8OY+PwibYUjNH3vZH0sv29Ye7ySyadCP+aRZ7MSKo4o4HA3reGucXAjmSFM+D8hVXPB
         Q8R/joRyhg4SrxSnvPW+W9U7XNOMMz9untriOfjZ2BmCps/YLQDmXuw3HjxWpWEQL5fc
         tZQbHnMFSc0ikk9RvTck6Uz2AGGaTrEp7n+24oo4C70pSVKkznuVrdQkZ4PbfNHYFrz2
         BQLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951214; x=1798556014;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=hjgRRyZmjDo5uadAEO4jiB6/9JGB1J3tH7gomPMHjWS19okn+ZzTtAlVhsGLyVXkkU
         HQs3kmF519BpJsTO798JUbycJAGlUe2bvq/ZX6wHAszx9RKS3Zi3lZlvjiGXGdqfJ7Db
         qWPmQ0m89YV8c2EQ2TG03VY6mQeYJzcDfjpkNAEx+Xr6m5auFD//VgPStK233d/d2ATd
         aHhmOCsNAWezzPTqZitR+tXLCJgHMyToIAf++5Gda9sQh4eGLcphYAZ7cWVgAoFEkeKi
         KWi8WCaxXnvKGyNDs5+d9iwnS7YZLPeUh/7/3rzWCYx9k3XWG8XBPWcQS9XoBzleMqzq
         Ho0g==
X-Forwarded-Encrypted: i=1; AL+hErFzK2kuACD25V/lwnxRQl4XAF7Cv0jP0Y6LhidIZ9E0m8gapoqzExDC2irFU+HGdP1cYry98UphiYGvcZpn@vger.kernel.org
X-Gm-Message-State: AB4q+uHNeBDMI6Spi+mJtCJqKFTZ1baVLIfO8k0Gs1fKubhdBvZOJHlA
	Eje0JM5jT9BqNLTTupzSZQqk3N7iQAi2hfA5GVxW7sufabqnCujTSvDxDD4ZZU73IfZlAzSJD4p
	V+0ZHUltJ3FicqdYh+XVgVAZLpWJCop96oZMSSmLprVIl3roeztpf482fpBK329Y9VtuzqkBClq
	GA
X-Gm-Gg: AZFdTZce2rZuzQRTUheUKhNIr0WBF5MaHvaTNLIyEZPYNR1WZ0rlQbotGjVy8RmYbSu
	xS9qq+wre/ny3nZDlEqakEke3t2qQC69Fg2XtGOCUOp07rRLHhqK78NjW2aKyZkJtK0BwYPN6nu
	F7HIQJ9RKf+/pWmCrfvUMiD/G3CZkcimv2Do4O/rJgNffc+7RJHSyAIy2LsFbjChplXtGvzzNel
	mjiJcKf2MLa53A8v9aYoSQK3cUMjOcJYTgq0O8MclPzq8CW6jyX2JBy27Bd0gvA54CEhOSOQGBZ
	EXw8uHghaWTxPpzBtyNE/nLnbx7vx4gdvfOq7SvcidhFERZDqarZSivCBDxZ7ivkFhRTbZq/iJ1
	RxZFBxiaDxX/2g8cE8mkqAjGFwVBBOzsanCiS6/F7dt+Y4FuXbfoRBgWKQp5hxCCQXffrHK26Zv
	9scTRQJGudYuTuzeKHMYqpX57xiCvF6pF+qaJxY8HYzf8CG7yXUF6m2apzC7gJDiGNtHqFFpGC
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356091185a.1.1797951213617;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356084885a.1.1797951213087;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm26247811fa.16.2026.12.22.06.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:31 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:30 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
Message-ID: <hjn2pom3t2vw2tz54y5tdu7bozft7ixfrsaiqtibwbi3v2qjus@pbynwr3j2xco>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: s3faVlvqJvBfQFtGsF8IGhMwEr0WvYHj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX02VwzaeHYQzS
 WjdPEq0efNk6abVVVaOGPcQHxmf8F8vWOANgIWoivfpgb0FkhTTkBtb2gBbkcLzYeQ6mCT/XmXW
 9MQ8aYjBSR+7XXjV0h5Lx1fI/CcQ03w=
X-Proofpoint-GUID: s3faVlvqJvBfQFtGsF8IGhMwEr0WvYHj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfXwa3XkZQ0qeIU
 f2rgG3BM5NJ+r4LA9qTs4DEMZEYnjbsJCYkD6k5ZWzNdqdSp6qyBaZ0UFnHE1YpCpR9w7yALhow
 hLBAoateyBirNb0c/qRn6Dp1GJC+0oIKS9txhwF2u0trFnnTOZ2fevCgCfjCPtmm3YjQ/RYqtO7
 e3lrWU5famO8IB1heEW3Qo+is3XiSWSeGtwUrBG9UQmnCfySMv7cNkrlzqzkcVbLzkf04iPtkme
 rPRqhHAY+Ejz7zWmHoe11gamSQ1Ivp9NE3inFsJaGz6UI40DDL/Mzaouc6VZwnXLIhK1bBqM9fd
 1+XgNehhAJE+b1MbmI/HxGxHoo4rEKZZhyjabo3/64WUxgxRBWuyBlmzo7EYPUSxB97d84G1LU+
 9O5KVKTB1s9JWTC7mlthgMpZITRdH/hRX5F3Wv6Fqlzu5NCktEb0te7ZjfYr3MlrHfM4zNXI1cu
 i3pyAyWZulzumtVaZog==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a8eee cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:22PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
>  1 file changed, 100 insertions(+), 3 deletions(-)

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
