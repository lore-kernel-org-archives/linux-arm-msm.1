Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308997;
	b=EmfPuXFz8X1nQZ4y7mmwzeE9g+ZmRdJpuBYkZNWItwD1CfsMMIf0Odaw+hYfmzXnqJQB
	 8motGltI4PewBS5TWivUbtZXtOTZy5+xmYqEGCphtbcVs4xbj1bL+deiuHTEHiw8x6nvJ
	 khhtgV7TCBUZeQPkiuWwhVJgiYVHqF7nc3uo3EQTN7+cwqeEvsZ+sCaGukuKKNRE9rjJe
	 wjsuXR/q2q6JnRD3rBUG0HuEHaKqVcKc46JKyupsDK0QTznNDFAMywJ108fpDL32R+5Mr
	 vqRRz6tkqzXLgiXBWFKCTMpfRsa+dJXjTsCQNj6HDJWgz7C+NdyBH6eD9/i902M+0NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
	b=UjmwCa7ZlhqkN5rn/1u8hz5mBBMtaLuUKwp+/FLsJvnZlzwCnCTK7l1SJlo9Kt2PG2KS
	 0J8DYVOxAf9A03ILivb4PrJZXaThJS0RSmbQgBp3001/jKGu/BIGNuja+cDtFpSe9S2OK
	 Hw0VfUOKZRgsezeFcG7Z0gFCNDn8NxAk7kI28tPo0Q8czA+mrAdH87e0toXx5QVm7AopA
	 j23YuA8ausQjncvdW3hZZu24tYaHqO8R09cbc4i7a55xu4CqkkVNbHEdKDdpcgvwvfOis
	 T9SMKgPls0bPP+ywlGB4y38h/AGLGgK9J/ehKgDA1qXC50wJIpmG4w2tHKzITomVOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gbj35c4Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fCz6O+SS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE68606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE68606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gbj35c4Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fCz6O+SS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYTPb3664103
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:43:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=go4LKzu7wKhZJRfbhf1YOo/S
	sqcUfYwTVH2/ZYG+has=; b=gbj35c4YjIfM782MlF5IjWs37vJm/53YVtlKYTNH
	o9sx1A0OKA8ZCqQ2PNwc8sYUBAROdaQ1TNxMN+U5NtjyJed6kYQ1DnhYHGP/mn/5
	1OcrqCJz1ZZzy82fS840NFhC8DpcVX3K6+nCyANM8NVgU1RhKuEcO2s+NYvGxGqz
	+QGVzeVheYl6c0jMytVqR3as0a9278tpWqn+VDrKxkV/iL0K3xHnKkJQ0yOJWPZp
	4ypeZEgPz0T6j1+Ua3dI6nyLpy1BrDI6NQYk8HacKpTareew8z6UaQuuhrvAa36a
	NIW35CCmHDhXtIyX/UlLEwBMM6xVUCIn1+WDNXK0DwXDIQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41yfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:43:16 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso208514166d6.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308994; x=1796913794; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
        b=fCz6O+SSC4fWHR9Cs34Zq51sHIjulOdtXKGXKiXADF/dSt2aw8ANSVRiNLI6XhpGLJ
         7ia0lT1RSseZzx1tQEb557OGvqU0H24OITJ5cAK0psD/3YoCOb4XOLmx5jbmcCZoDC4E
         sso8z/544vjUZ8COzAz6PM6BBmc9+hz5dfJYUZEVY+J0jo4HsaEt8Pj4lpEK3NOzX8Eb
         N+9uARyeRxlLaU/SobnoEBQkqsuDSshRc7WKpdk5COilIIpWzLWs1yLyM2iIs0WD5P6j
         +C9M769zKp6JHsHCVogG274moK4VTKiKi1sjdBFHtYKhOJZv5PZ12ahLtDcc/BcIcwtg
         vFzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308994; x=1796913794;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
        b=RZM2XYpndIksPT49oUKj5HrjYlJ6chwsV4fJPJw7EfYQPZIFZBlUcNZYi92Gh5zdxB
         +GWyF5rwEBDzND7FKjgFh4hnufIJChu5q/k0wC/s4hwg9TEzbJP99vpnpk6vRPHllYJX
         big4kcNasQsXunudgPbXx9JL47GvsjBtBDqaAGStOgLMavmxVKYphIbdCxEg+l1E1v/h
         ExkehZDA/l1tJ5XY1OxNMscDlNItc0/mL2FLhCixmxlgYOunPR4Frj5nlwrQKPWgz+sv
         XSzYL5BYkE1wwuaAlW852kWRgmpV4W5ekgwFrLAPDCa0PRWTlKurRixxxZ/PeNZJHXxX
         mDQw==
X-Forwarded-Encrypted: i=1; AL+hErFeQKUgHN4PoRQQ7fAmanXr0U56S7K9V9bTKx3YPwHNnD2v4YlzucT19avlFtqlK6JUA0RN2CMzc+wmcKOx@vger.kernel.org
X-Gm-Message-State: APuU4Z9QojAuJwwh1tFNZHR/NjVsk6L5fPEL+/z9ySI3GpR7ZYqhdskO
	ozYm0vsg9SYaOhjeVuMoAp/8KPGY1GdpwrqIaEnZpUds/4xDpwPpwJVogm5+GZyNHcjVw47Et6S
	Sz677rTuuwZ8J0Hjab4wt9gOVKREptzvdTdkA9Xp8QPb+2vIb05tZQJP0ZAZKzspYka2/
X-Gm-Gg: AZFdTZe/vm5STRSuRu3RMNbUU0G6ZaskEYy5kF4rEbAHVOGKMq7ta3FsIf/D5YMGTro
	vJN1wGYP1v4ugodF/ow1yBvSg7JHI0ofJPrDu6Z+rYmXGxvgOThciwy+l3wYfr94QAZebcdlg7F
	N9pq+BtJeD0ExGtb1pxV6Jj+DDDj5MJP8Luzohw6Kl7uz3Tx/bJUfDunR37C906dpgRQtfhJ+aE
	Q2yt7leCScisdLpXFu2a8Worpy1/Suj+P5bjnmnXofOmO1a1gsL5xEA/RagdR7s0By0BF54eLgc
	xyDbYaxCMIjsyHy2QtAOWopu6cWF8pYtZiiIBzb9j1vIgVDGUl8Oe6BMzKgtHB5Sq1cPOQhAHMV
	fQz5iGKEAN64dciyNYBpMxi8e4u8aMddGGvrTrZU8+UDXpEyOVU9HJtUl/MIh7rg=
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3552746685a.44.1796308994479;
        Thu, 03 Dec 2026 06:43:14 -0800 (PST)
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3552742385a.44.1796308993833;
        Thu, 03 Dec 2026 06:43:13 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm86905337f8f.8.2026.12.03.06.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:43:13 -0800 (PST)
Date: Thu, 3 Dec 2026 16:43:11 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 2/6] clk: qcom: add the Global Clock Controller driver
 for Seca
Message-ID: <yeldfllsk457f4oy7wpf4ajx27u36qqtyopxkzvvob6cb7cjs3@ngzvlelwragl>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-2-1781298e658b@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-clocks-v1-2-1781298e658b@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b118004 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=KLbTmeROKpvlb28Wmn0A:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX1f2DKu6OYOtE
 xlVtjkUim4zxq0gv+TR/KLJBlc2sTajwU8H4UQZkWNeWbZy12KTVFqGTZHsrpk3+dOgNfygP42/
 iS+7jYQ7H4V1bc5Nw3da9Tj3Zy2mKXBW3ypGFtuMcKNIjQUayR/MkmV1mvzMPjXpsTfo1ViyxoF
 r7FQPvPu+/nnA4MMFSD+uM8CtujnPTF+mjrjamj3uv9TrzfLQei6Fuwzdup2d73kzGCDdVk+JKR
 P7hAgrk5cVSU2yurrKU4i4VV/9uAqzrfVSPYlEdzdQv1BKqSbBoxrwVGfdqeBSOWw47jj5pbAeA
 DeWhJUNFHSnELuvXSGmMv1k0wEmiprpUlmnZ/bXmYUo52PjrYOhZAPj+GJYP/B/wERMKDaS6VGK
 PzpgBSm9YykcIAAh9F4kWCX9E8rfoP4nEd38XOIl1th64QMzwE/Itxic2/gTw9ve+/WDwh4xYqU
 iM+UW4eA0xGpqg/5rJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX5KRw5S3dC48L
 AaG/rvdI28HZFj6rvyJLfeTgj50H9YQlh3vKeyJLGBbNuoSs0DEexCAf/JDiOZujquWbLjpedIP
 eqyFcbrtaAY7NI043F3ra8AHxWi21g8=
X-Proofpoint-GUID: 5vl3pb4z-btKR-BN8ol7uPuemleCUgO-
X-Proofpoint-ORIG-GUID: 5vl3pb4z-btKR-BN8ol7uPuemleCUgO-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

On 26-11-27 12:41:31, Bartosz Golaszewski wrote:
> Add the driver for the North East and North West modules of the Global
> Clock Controller on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
