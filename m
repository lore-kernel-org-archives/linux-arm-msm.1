Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222749;
	b=KST6MIBtDD9RmdDY57frHy1x1KNzL8M+0Z7K48d/tnfFIA5RvtHRSR4sZGN0QRCWl8dc
	 cZeVgcQG89fA1v7ShwRK1LbUyZTbMzRqH9eDaSVlkbbPXJ6MU5/0PU+pA+CwtZWVFLamr
	 DxaJFvGpkRnwLJuQoBEeC+Saq4atjAubmHjvM/rIOT2FqJGC2Pkr3h+wzYoQqzzHnHptg
	 ODAHAV6SmxvrybeOkRggiONQBOoaLlCjUj3S7OQUG4E1yX4de0FzJCyhV4AFUIw1+Rzus
	 VrtzTUGvFr6k7TKdWX/7VQ09nTAQozvl7Ak/IpL4N2e5eZcPvsIxmGDvUs97/uTnwJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
	b=EPvXI6WWbgtuCqzTOleoUi7jjHd82RzRp1oQybdnTDRSJZaYI4fZETlCTBKbQs6tMTRG
	 AtMNtwmtXpaifbd/QQVwHZknkalbQkic4inSvyrc+E0D4Mxx+8tj/aY6nYTgMefReSfv1
	 GowCCmcuGpjadzm3altwNl5S0WRVVtlIpXL4RBLZv0tP3VYpf/OaDalpipunm3CQw7JX1
	 LUr0aaIwPThOgPEd9M1u+jFkRQsdsWVtzrN9eHwGINuW2OZuePVadOfUOrAog7a+KwTgQ
	 kTR/o0mcJAeKnSo7UFktsWwYaTjUqbzMywNjhp0f3p4QKoQNynxOcRnOws+9kpc4cEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gTWSlBPH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WJEnOsr9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A529606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A529606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gTWSlBPH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WJEnOsr9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1DhW776679
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:19:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KLqqJUoQioKM3Bx6kavIr6C4
	9cNmDoae8Mec/7IEuJ8=; b=gTWSlBPHc6Rn7PgWTe/1sbIKEve0frEXfoe+zD7D
	/GDWVKJVYCBtvLwKeiAfjTAaram5Ow7OiW+amIULrhTn60nPdPeL37bfrCqu+tUv
	pBR4wJEMHI9psYRiOemhgDXsa1rUXn5Q8ADXoDuM25sLsySUJf8DbO3yYcvwzDDI
	/DLl2PqRG8lW3F0g+kCnTNZY/Pe+ZYQNdqZg9TeDN7dFjDldmEuDFUS2Wj7mXZEC
	UUXxm+1/XXzUWRtV2HS7TNFmc8JgnytTesg9uZRNl/LmULhk4Gn+psTeE6Ab9CzD
	KB6k6xJvP8r+npRPO6187hFXWH3VSBo1XFPHw/7iKQz48Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v9a9s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:19:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524f0b3854so14460385a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 10:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222748; x=1798827548; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
        b=WJEnOsr9tm7yMVVo81gLjD0sAsEMYCAUT7T1WMprM5L8+xd+zoHH0Ob+u9FXJBKiV3
         y/DOtA8/TwtCZimph4xBGXCuOcMl7nJ6RFwNN5BEPAEqFY1sE3Q6dF1ia6jPiMGXR6XR
         Hp/gBao5AGJsnmu4DMMGwhB6G++y/ercfrEUFZX0u8tS+7qUyqOVqAXT4DIdUZl8/jBQ
         AE41wnkEP+mnHEBcpTWsHwrf1sPHcVVDjxgu43qa6SSLibzyAgxX4zr4JHDY21vMoBD/
         p28ClcO2VTylmPCGMLWe5unqhMdyLT+0S93gwhReHVvy4Avb3wG1m1Teyp9n6ACIC0H+
         1y8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222748; x=1798827548;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
        b=pfL5SfDDpjFQ/c9gSGHIDF5zw98ag7IlXXb1yl0Qrg3QjZSGrq/5DOAg9WMeeCpcGP
         0r2g3JActuKniHex7c2RHRmDGc00qsufpHX1UMUWWd6JSajl4Qy3j+vb99AE7XffvFNY
         NgtfJEkc3hkDmAfUyrEjirdQC/DokSVGXm8a+jGYqQhDEpha5p8b6oiIPTA8dUDwXrrG
         NzrmWkOX3WRNMFO+IMuIsg33KlpGJHtTKc6iinXRJPIANcm6o2Ljq5Zi+GPBfSIYxMd8
         p/i4n8Gckmt/L5hsYGr5AnVGsBpDSbFtnf7D3/rtZZb+G52ke4InEybbBEnhgqvTpiEg
         pRug==
X-Forwarded-Encrypted: i=1; AL+hErH2w/4RL5mCFy2lCmsBMN+Ycnukc/8VVGh7LvPLxSNY6IkJl7r/U/OWQJi02jgX5FTTcZJc22Vv1yEaUW/9@vger.kernel.org
X-Gm-Message-State: AB4q+uFgZP185jb4X7X80yUrCIlEg2RZdVQWdaoVicgYx16zGlVW4RSz
	IgvzdGVOBJVsru/lzLi2Apd1nCtl9JjDDlJjDmb9U2KeXzxkqXu60NkajAQmeJZguQiVPPAmnbw
	ZFB6d7kr0MBrADEcfW4aMpJocTq7GiV2WT+Qm8WX0WWC0ohpsb/bM4mxXwOiyCElg73du
X-Gm-Gg: AZFdTZdkpH0JwVpKdqY3C5K2GyMH5DrfutdCnGXDuGawDEQQKhtmpFN9yw8KF72Mot2
	jEbhsX1d94tJK42tQZcoo29Hz1y9voKYiEniA56r8PwGP5mXzHWhqp7q4dM3UuhduCGRLdCpe8u
	iuKsSI0drimDbVCRJAVoTQzn8l38L6z7VRdNIEWgZLyMVLav3ayr3tPvNy1H3HisoedWVESgI7y
	y0TAZfYwV2uj8ScTEpWuZv0Xv+AHBdve/MpF/uVNp55azKBRZ1apCQ37WcoEoOjiQ+mbk7x2z30
	YQHki7Ro1T4jZgMxyTRWKG4bVsMMjSQjxWsxkzmWigDVWuDUHSMTsHUJ5HJ2ScwdIti64OSdZ1y
	uaAgVa82BdZUa2pbTCg6FpV+mV7sJMVc4Yvf7Q2oT9Icmh69U1jRSakCNslWIezBkttPfOq8Myk
	ALN/mNEkbNN63s4uChQ0Fdj5OPqk4aV98IWk0UqOBXSx5B4wA0e4/GweomijXN9WGq+jrvPHmq
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr2388961085a.81.1798222747589;
        Fri, 25 Dec 2026 10:19:07 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr2388955885a.81.1798222747143;
        Fri, 25 Dec 2026 10:19:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2557cf846sm25698761fa.23.2026.12.25.10.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:19:04 -0800 (PST)
Date: Fri, 25 Dec 2026 20:19:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Liviu Nicoara <lnicoara@thinkoid.org>, Burke Cates <burke.cates@gmail.com>,
        Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, robin.clark@oss.qualcomm.com,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
        Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <3jhunpvvr44j5ubthy56j2yktvgbodhyibcrz65expluomeli4@sqlk65pwhkko>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
 <20261224232857.5670-1-lnicoara@thinkoid.org>
 <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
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
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX4bwFVTGB6H+E
 SbBtG5YgLscX3SFqn9iEQh+beHlwjbEpWBsS0UEbYMODARo49215grc2nMQ58c+ue0kw8i7/Lxr
 8TUxVNi1lSHTcChwsTbPX0TpSabDs+I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX+Mb0unWxLSHJ
 RtcGPVO1tNDhmSTRXAR2YqD9UcDS+MENeh4YmnYhgzo0K1ZcwWmTYWVvTHKTb7a36OlP92l9IXg
 HhuPG8WJjM8xz3lPeRZfJRukdp503mpiigrSgodmt0+daN1qN09PcQDBQFxfKBTx0gAQ5Uf5icY
 PDd1mirH7Un7sIYDzrsuZjde0dYcDGhH0LDemCzbyzkdgfcUzi0/zHicxzxeKCmN+NPvlngQKrk
 XLtQ1ZMLMbkp4sqKUL3H8s1no/nkF4rmCICJ6tlJf5zVIittCqParo+40064pWMBt6PdEiTso06
 lFF5HhcgQR+1aWkftDiiRhSAppcwvfwN4Zl9FK5rg9joU1CoBqggffhBOeg5WUoYSEkeeCkIcBf
 KxPz/yOYSChAg3VOGfITHvnRdLU4MusvIQx1NgeAB5I5AqvY+EUzhOalwN8NorzqOnJUS6uE/b/
 BaoqwmI359AY/3V8M1A==
X-Proofpoint-GUID: Kjq04yMJhN6levw3xh2YatUJj2rTfewF
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2eb39c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KOsBq0R2AAAA:8
 a=edmAom6DnboRwdwsD7UA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-ORIG-GUID: Kjq04yMJhN6levw3xh2YatUJj2rTfewF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Fri, Dec 25, 2026 at 10:19:25AM +0100, Thorsten Leemhuis wrote:
> On 25.12.26 00:28, Liviu Nicoara wrote:
> > On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> >> A Tested-by would help if you find the time.
> > 
> > Following up on my earlier status note: the organic
> > disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
> > patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
> > [...]
> > Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>
> 
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
> 
> Burke, Liviu, what do you think?

It should head to stable once it is merged to Linus's tree.

-- 
With best wishes
Dmitry
