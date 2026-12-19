Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679833;
	b=NH6aogi/efs4Xsbqk3xQ3c84EsDM2xHz9fiHcksz2zISUzcGOLpivWH3h1sBGsNHOW3B
	 8k9YNQVchZp802bi3M+WYLElNSRvQh2Yre/H3gTwfcokbezT/nPBFoauhaqy5nv1jtKpP
	 9jMh5E0Gy28YDQCxNeDynM5ob1pEb4mHkx6v/V6Dfa0ZbQPUhKfEgBBZeGybvFOTQwMp4
	 MbyIvOS7hjNkR+m9djHq3PLWL2dJ+z6Z5BRdXMiFvU52+4X6PHKBYwKx7RZ0jwhouF+du
	 1fk/n1mdDWaRGa14YdOzKX9V/2bHFAmr6ar6OxhAIiADZ4yDD03YzFFANFpXmQX7xlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
	b=CcojpJWES7cc5ciM1e9hLr2Zl06TLDPd67Gxyp6tVczi4gvBG1NcrF1gtQrRYShoH207
	 wfmDIhRdsgzT0FySmBINBw6cZ173KYgvqFsDTlei3hFF3/pgmxD5BdBoNIy6EGllBqURl
	 0EoaEx8XYmNA2/8fFOytIy2a8J2pGrm7GOvOqfcmyg06PO1y+juvv6PdcLUKtW4OJ9Shx
	 isX96cxT/0l5X7eS9VJ9e60m4bX8iUusBKbxxNAIGhJPtX3NrPM/5ANyeMTft+fLV++kK
	 KmG0VtZjggLjaUx918YSUlhn4GBObJEJYjX8gqrdcYaG0sYTemfbNWTluQRtbwNeOeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4656606A336
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4656606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uoKs2720661
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=; b=LZkq2Eps99vLfWri
	Ik9TUKFVOMCbP7AUSOFkRGDRYpckatHKCDFE6IvExpVnKMe/1FHsf0sqt2zp8AGn
	23SlzDrMgyekN7elfV+aBWx8IaO3Av7pRnBPKxVIVvKd7isQ7X7wxlhWBYT+R4+/
	fk9VcDnUWrRdNrQcjh5UNlcsw+Ht5RA1jh1bkyGTAzVnqvdpC8wB1Qat/v3ceBsW
	zl0TJ+KC5/qYiVdw7UMty80qAY1hcyJyM8gKYUd/D7do6PdGv5IDwU9LAtnCAfxw
	lavFCGWXi53Nsta6FQa130f7nXtHqWkh4m3hWk1hitoT2j4q/ync9g7dkwAQXQ0r
	ZJWdNQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8pna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9524467e85bso6482985a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679830; x=1798284630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=Ih7WOaZTDnuLOwNGUe4HbwiH1VKzx24nhfnzg9scHb3/yXhbIi9rBa1XK2USG3OINx
         JHKQVM/ga9eqwhSlp0/b8nk505fyn3i7gpBZhjSUVkMdbTOh/DVjYxvA3rxQB8hoeKOO
         /mI8xMARUIXvzU5YBnMdu67bHjYdNS82CyMUUldo/rcSTItDHdDrS6fYAFN5RtwwhtIa
         I5MbKWkZpyiCxXQ1fzSVS2CIQu0ptIlCPP5YLU0eHdYD21UcPE/6nSnR6xfPU6/HThB9
         Z8eHNJLKuW508nXyarQDdxMDcRSZhC7wFKThI24umxv4Ilm2PeJqvuMYI3YNV3b1OLCe
         3C7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679830; x=1798284630;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=L0WpBx4Y8L+e943sBFvyRY+IiBPNRRRtZ3PAuZ7GV4LFkmVJTZLU3zFdYWmUUm7teI
         Y9xoPE1uv5jxDyq0PUI2bZ+/u/f5u6nJ9xk7MX24/4z1IQpDxQeKuzRLZYiF6XBl8KQd
         VXE1Q1t7ZX0Yl+KTeYdnXhHSxjf4Y5X9xa7GIWJACsK52dJF8sAQcgV3/uOp401nMZNI
         aY50jvSYFpIJsD6s1w7WV7rrsq9pvL+o4rCedEoWBq1pV6l++mxFZVRclMZne72ox3Pu
         6LCfI9f8s6da+7rBwssW8XXAVJ9B6RPARXeFZ0BH4toJ25yPUOVq/hlFvC6T9E7muQBs
         BOiw==
X-Gm-Message-State: AB4q+uFFabSLKkluMNutaAzRrVLTRhdEleEWIAi+zNuD2QjHPvsFFHTF
	RV8/8/5Hb3+xhaWn6ccr0JmrRe2oX5dJvkh22xlNGmjkOKAhRzDFJXX/KTFTiv3Rm6HJ4ONWFwe
	VYqgry3x7j+DvO8p7DskLQDQEwaUoRG/mP8bvx5LYagCCK7v/rh/UEP3fS/DYPvRZAe7B
X-Gm-Gg: AZFdTZdCnGSgXpS031ydEiaIjRgH0RtjoM7WFf25UE5+0Fw2ZL68AXLXTkOF1hoWZeZ
	TyEMYbptpXdhlA/abLH3lLOAA7nK+MiJMSWYkChd+LUkBe3HPoop3y1vUns3xzFAJPuxUTWaO1n
	TXWnGUeN1BhYZSezHj6u6qOy3LHr0UOd6JtJcnriiRlaXykFIC38N8LuuVBGBBe7YVPTw3E9Rdy
	q/Z6B0rvzgp9zENStGxYBtx/deVgQwb9M4S5o6ldRSrjLZjEcOzAGWtUWfW5Ih/6zxObQ1Uj3cq
	XJokZgv0g1xReJKUIr1xSWhNF0n479oKqwhqWyMDKY5NeIkK/07GDjGRQ9iSmwoKXZf4CXqDfXb
	myDe5xk10zEmUMzllFjrRVlGGoSx6w4eqyY7Y/X4lIkrPCVIddipRSi71l9KVMeNRT64sIQskim
	/N/ky12Q==
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280371485a.2.1797679830128;
        Sat, 19 Dec 2026 03:30:30 -0800 (PST)
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280364585a.2.1797679829625;
        Sat, 19 Dec 2026 03:30:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm344781a12.14.2026.12.19.03.30.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:30:28 -0800 (PST)
Message-ID: <ca42ab2b-dbe9-47e7-8e94-1c0f22e712d4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:30:20 +0100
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
Subject: Re: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: MJpvzBIGbAniZA_t6H8DZPuX3PZo6i6_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX09VZKeV0tKf5
 PQi6xLLrxK5y42Bz3U0QbwEdfk85050H5LEYfwaf4N4tuaf95CrfkVuBPCbZwZqR8eD1FoAReFQ
 0D2pO8Bv14zR9xrahOyjGyGAQkydBFk=
X-Proofpoint-GUID: MJpvzBIGbAniZA_t6H8DZPuX3PZo6i6_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXx+TN0A9QiVNp
 MQfRcO4bSwdcdyy0/Gp61VLW6doq+nEzwA1jCEZNUfXoLilcLouTmoNkUiZeQwGeZvikOy1NhFr
 9GZ9yx39OVWcQbj1QD5W5wrsYespIiX/liSe3Ur4gB6TjJJp3sq8Q3nekMnlHj/dp3N9uxEn4dn
 bJMSwpF7mee5wRm3rNVHcTu9u/WI0VxYfTc3YURWfujj2YBELiomsEkF14SHRsnrXY/BFB0HhRg
 K2nKdNQL+VlAvKrS5haPi/SvN2l227oR99uGHmTD+u+KgF+266HsgKcH04spgavIW8jBlAkCKC9
 P5HZvebZ9RArroFfECh8mvYnADE1B4jjGpJtHQUr3swX8+zlG/QiSOrimOM/2nLgNjfVTV4+EqJ
 ul+vsO4kw+ttWv2TTCzb707EGr/5f4cc7nmXfkbHRgvbi64/CpWbFJpABiGLfLOBL7sSETbPe14
 fpQYqo8YgvY0N37VWjg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266ad8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
> fuses its open-loop voltages. Skip reading the quotient when the caller
> gives no cell name for it, so such rails can use
> cpr_populate_fuse_common() without declaring nonexistent nvmem cells.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
