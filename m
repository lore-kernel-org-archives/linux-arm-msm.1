Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844924;
	b=zys0XMB63cHjN9E+agL6YgwALN8foMeLO+gVO1cm7EWTwo4jM4WPsGtA1DZlDaHGiGPS
	 VLTrKAR7B8tq18DXNLkR4U7XfG+0TWbUo/fN6CpwygNp0dNHPoz7rYyueuOzvg+sAm8yl
	 H+1LopIzP8X7kPX0UewVjo8IBWcmFub10RQVqNhOAcRLzDWzUG5TD6luhnF3ykjxuoOQQ
	 GGrLZQ6xOzmldmb5FwrrNNt0AaQz4K7N8fgxnMBb2bveAq/Rx3UPWinpxLYw+coLpliEr
	 NdivbMkNrRzaGfUuU/mvTOAoV6t8hfyiRX6oPLsL6WBgnPjEoyf+MtMkXJq/9i/FxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
	b=tFU3PpYgpnbeVjrG/Wxk8fCTmeEvAIKARkPIGkN+3+57ReuJRCwuJA+JIwLIP4Vyfjul
	 vq9b8ERYIuaSI552Lw5IyhkYZwWDgbmqJ4MPH1uj1Z+8eBB0UWP1l938LGZFwoNBQAgj5
	 TcgzsxUj8ajEPNZ65AeXhpX3pLFApb8Fqy13gTTzYaPEgBPQR4UZAGP0KBtFp1bfYQlt3
	 9knidAKwbH5jDRdikOTd0ZvVGX5EzGDOzp1naGlIm9sT85hn5wBVR5vRPXVruTLdV8TYi
	 FpCltIBjXSrgxMtw3dMTvsHJm+4BWkXbKbO+LDS1NUfcs650CtPXjpsKN7voxhTPY3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bApnp6cZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8D5606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A8D5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bApnp6cZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jlF6911362
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=; b=asDHlzJmjCJU7HCF
	SgQaJ49ulb0zeeWaRtu4I3SMtUoHNB3qarlquvvLFwXHUH7MpTsmbDIWMmjfOv++
	HJ6bWEkW8TuxKq25JCch4z1vlhxm8FK2ESmdsW/asP+D+NxiLNzeNSNWWjre72Af
	pbwyfQA3LeckfjHBpdrMpn2X8hG9UZWp4Cz81ptWV5DtzS1C2beYj71hFyNLfadb
	Rqqux6hsd6ysoRiu8meLi0EBN1EAUiYFSsvYLisK9Ot+16Q5fWO+ZlO0Apu2VXYK
	UPn1D0FZwgym1HRxdwdCVxRI19qeFfTVdBjxVMwIV78efsKsZiXtMJHxERSWXlj4
	yE7xdA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx84kt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:22:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cb06009daso101866985a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844923; x=1798449723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=bApnp6cZpb2u32YjNw6irzNYiJkB8SB5I/27JXrYNqwQ2t1osP/EyGoQhVLeX8glBC
         W3E1DFxJeOCA0E3uqbXYB4Evs51pidtiLsNITD0UkMK8aufwDrRuVIsDBliaS86jiQpE
         h5JZkpXznT0ZmqMbslym6HX/Qw0LeN9GgGqxnDREsgTDrthnQmyQxffzHEKdHX76EisO
         A7I7xtSFRRFRoGApdHKJohiFzQYylg2/ZWGtel96fhKvqxVeC/U2aSeXkGYi7Q50arMK
         PiParnSZbBOGkC6cqgeViGhNfEz3KEblGUNG4IFu7lX6KsQHs/QS5b9kNQldE/ldZOKC
         ou2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844923; x=1798449723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=Nclx+4q2Xoc/Hrtk4hW37OkDatnaR1bxD3P9nnSulVm+lOoErGz4IHcJsEQIQtaCNY
         fnU8eOzlRivZuC9YsQBKeH33Yms8Fmkx8uKyrJM78d9l5RaCwL4d0h+5FBSOgK4B4twr
         nLX1p9KfwIOwNWXxxKsxrZE9mTf8+OTbvD/ZTAsEkcaGPLMsxUkgr7hmG2t3zpR2bTgS
         Ff29hDsks6pOtNlmFgbbT0tn3uVO+hioDh8sCLo8oX17M+j0YR768QgFu7NHQomUpNKp
         bPija2sCo8VFenfxY6S9LjzICGY0/XV8pu/RA46vnHpW2k0F33PvxYQMDShDukBqZhA0
         CPLQ==
X-Gm-Message-State: AB4q+uGmG0Dgvot7RJnxWtrBBouOdzq/vllJg2GTPSs2IPrCCfdK3H+G
	MKUm1Daaly9RrE6ytUubULJkR1psf2xHV9ZySLecoqjrPM41OVQR0tHqjvNml80DrT5BDBzx5DO
	CzdpDUcPkGSULeE7exDZhHzlnlaoHXxwrLIfSNn3xaNoBLgvw+jmCHFtwUVOq0mgh0zpO
X-Gm-Gg: AZFdTZdWo95QCcniYjetRfcTKc5sEv74LWZRys42GuASWZk35ZuhMLo5tgmjGx4gsfD
	jnZ8s06KvaPnQHiM8TVBLXwZkR4Y9RW12eA6l3RGRaBIdfyyXYfLklaJ7eMpz+VTwhEs/H4PooQ
	WQTfyNdOxmaZG0bDxeo1SGv774X/ENP7mNv6+dUDzv6VimVPREevG1Yu/FuulqeeZbNP4z/9mhy
	hWO+EknOrhj3h3l2FtqoGBHwcjN60O5s9Dr6R0or20ukxQU0s/4D0su/omGfeKs+wTdh1ZIbpa7
	sa7bvIz2usgOoT78B9VNWIpP/oTwTI6tbl8q+sRY2VVUTPysl6TnAphO6Lu5YhUYDC24iuKtIv/
	5NCU+VS40Kb7aQQZUQM1ih6Uo0UslCAfoX1PXXur5l703cC/MdSZ1l4equuC7tx/LJsctXzu6fk
	qINt/cVA==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347781cf.5.1797844922871;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347111cf.5.1797844922312;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm152049366b.60.2026.12.21.01.21.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:22:01 -0800 (PST)
Message-ID: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:54 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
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
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwRTw1zkPKSTL
 qjZgZBSUlQnf8RVwV0vMPo18iigBT2uy0P+avo1t4a30Ors4/R+md0x7DPmCM1UOUmn1bLrKCYS
 z85ikgji44OBcRUAlZYAL50vE80oUFo=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28efbc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=fZODfC4NkjE_dla0KLIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: _QRXDD4hpFUIbXM3F230XOCtY6rYad-A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8U4XFWm4MpGF
 y54LCzC0AOYMyUDpqqO393uVEMfYsZ1NxwnQGQy0X6qr9tccNGPU0xNYPSD0kQ8j+WEd4GsTNmp
 xxi84ygF9FbdZYFuIFIyBAtVPb5OB7e3m1r1XJr2fbsRvYwIcAXWtsmwOoJIU0H0jcbgNHX5ehB
 Ytgkf+ByenqfbsFuoTOM1Yx3deJd1jEPAoAfMo5C6PoSIudg+MTi9K/iCq2wpehLOeLsqSQ+f+3
 hUHEmu1yFk0btVBBLvXgHWWmjcRsjueD6xvKsGlttHXyQmpFI7bkTo/uTkH52g6lYKw+liCMPvH
 +9GlAVLeqYwDNwTkiR/Oi1EZyubXUI0GP76EPG0OhzkUHPBf9kFlDwIrWuuAhel3N6YnOjCtAzY
 PfA5mkXnIV4xOu7gLkllETnrYJsnsu/rt8FNWEaJMQjM+mSH7DeZOUp3G5JqWCZ2GjvVlLR6xrf
 0ZuYzcQAF91JBThKqSw==
X-Proofpoint-ORIG-GUID: _QRXDD4hpFUIbXM3F230XOCtY6rYad-A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>
>> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
>> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
>> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
>> scales the rail, the top corner can ask for more than the regulator
>> allows.
>>
>> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
>>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
> 
> This belongs in pro.dtsi instead

Oh hmm this is a spmi regulator.. perhaps we should just create
msm8996-pm8996.dtsi like with glymur..

Konrad
