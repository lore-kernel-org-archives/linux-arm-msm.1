Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117478;
	b=xAMUFd31zI9ENvfz32cRgKaCqW525Ihc0ITK+XfvAyx7JLPfh97M3Y+QXgvFMOVuNclQ
	 PyzvbwFY2cRnd0uCu/QuDlmrZUavYDrVViLO10CJjgzyogquHCzbtngFQhJlqeDjWAiiC
	 5mTuj0oHp80IEHI7M92EGD4vX0hqk++19Xwecne4gfJx6tLhet7J7VaoQJAx9sikL/FQk
	 El+s4PMfgMw2jjMVaNWwHlSwfEkIBqTIWTRaw/lmOqxbdcKji9YiILTscxeNlRs6qr2fG
	 C/q5BrTNK5GtNLkhlYIDfr6+CYmrey7i2sgojyK+D3GjPwLvLwjl9Dkm5uWOkz/Ppsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VWtswO3hh+UKFbFGIAdIFS6A5z2noPENpek1rbN0u68=;
	b=mPwIC/Ma+E/zxF5UVhtoLQe17xiiX/7niNxfGsg1Hr+5KcTfnBOFFxWk6Sf8dtutvdbu
	 15bMas/o3pzVzbTAVQgFDhlvTyY8pkwLZ2fepweYbz+x+/xdvUWi3GTtN3Bj6Rf2WPKEB
	 yilyUMYxR/Uwplt7QadoRSVlI9Pxk8uPWInNffzpmFECw/AOnBpqmlVFcPbzK/Ur/sypr
	 DwIY/ILbfeFePWzbSKq85WNeCVuZUygZ907ZZ/9PM2J4mYSw3Zi6+U73v/IdpFzL5DrR8
	 hVuYN1/8N2/Xeigr04RKrhKPyCjh7yEVKS3fZ4XRtLpnQMFH9p0WcFXlQde+bonBVtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5irYASb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmSDcor8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B38D606A33B
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B38D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5irYASb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmSDcor8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaRsP069237
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VWtswO3hh+UKFbFGIAdIFS6A5z2noPENpek1rbN0u68=; b=R5irYASbM3l1pw3h
	R+FSFJNq9MSL/dyU7LM57Bbmi84ESOD99MEFO+jSkum9sdcd/FBcraCcsjqwkJS6
	4ZZv2re3fTTQNOmncKs4uO4wbVm7QrFEwYf6axECb0q6YQCKETDMxFd9ay5T0AG6
	poQbYq4S7tmT8quQNQBKiykuZa4zlde67aCuAyaL+g9ChaUZqHrAEz+Q7sJqY3dK
	+htYBr21KssO4tvTynEpwgi527YxmlB14kIu1r+DJHVY8jwL/5SHepjjTDIS9kI3
	WuhjEk4XHIySQMtEC+C2SBisSDCQr+1lzwdDi/8sX/T/G9e3+G7qaCAeQTWFrjdq
	08DjJw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:56 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd642509so55796386d6.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117476; x=1797722276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VWtswO3hh+UKFbFGIAdIFS6A5z2noPENpek1rbN0u68=;
        b=DmSDcor8mWE6LK17GF//MIMPMPY+IpCP696MV4IaFXNkmx2m5Xc5zx5Tbtja6QqAkp
         XIc/JqhPhUAJh82B2N8KGefjH1KpTZvJvDZB4h0HIIIS1Zvv/J2eKHSQs88cyT3Avu/5
         FTnCZO+6wSTdWaXzPCn3bLf7ePW0aPxwU/pdMNhz/DI1Kh3NNg9N1nJzg0kmvUummosP
         2WsYnKAShlD3vdG4Co07jo5zCnop/qnqkMmz+LXyBhYGFJ1PDQoFIpdSAHWJPOVSWssW
         vkkvcI819pXTH5R2ZoaYg3XllFjgSsNgXJjk/tclcTWfziV3wUl0Iltz2uDKw/WLMSkc
         Q1SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117476; x=1797722276;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWtswO3hh+UKFbFGIAdIFS6A5z2noPENpek1rbN0u68=;
        b=gL8ObHk9DqrTaf9BBt1bz7XXjS+qmTBIJvmOnksY3Uv4MbzDdo3+Q//fXACsQFnkAb
         PSVjbZsnO5zBSB07R8WLyHKORwf/xB86vdrRDjBInA/T538pmVYSJ4h5BEhdOCEG+Nr7
         CBjJP1eLA1yRDKtjFaSe9dQprTiUqbSuEqoOhbM3ZOwaJ/KqYBKYCSaWqqPge6mySVeR
         kxrl1jvdCtJAq1/rP4vOpens2kl7eMzmrjkr832cKlLQyBcEHI2GwUCdsmxetWZWemUx
         UjMoRkeER1ZYhKmaOXqRGDFCxyHWu4UY4CzdFsdkizuVvJTaxaz2PI+8/OE0ZQgodJ/B
         Zbnw==
X-Forwarded-Encrypted: i=1; AL+hErHJBrDWYXNA9hl2KHrfjzNCSdoIr0kvLwJ9uzYtV5KrRsfXTKRBWEiWQRDI7QBPRxp/wM8wTP4c+6Zuh38B@vger.kernel.org
X-Gm-Message-State: APuU4Z8VvKR4CYq8ETchI3es/0uK7BWJ9wBcdGe95dygkERUN18HA+LZ
	iSHzYY7yixW0s+WooD5LkggTHMHn/1UNH0HO16g7V8+NsL3T7wyDJSJ2IOlP0joWD7aBIfJCtL3
	WLhq6gE440HeTwM6jrFeTp+PjDs0tF50ZjV3ePypi34vnNX169Cbs1hKYutjqSbPLJpi0
X-Gm-Gg: AZFdTZeCu9W9Us64rkMZcBvHeXMz2xY9BExhjljXGZyZRbJ0LPCIM+0A9RbgipKVxPF
	5h9yiiq+3L9AuxhiDhYR9g97bjsxoYJIWeo815B+82l+Rr6VeVbtfgMBnXJLi3lx3qmjtxt51w5
	I+C3dazDiLoHvBAYo7n5D30+JOZjZ7qSlHHJ2vz7nMYmyjrAwEG8uvzYXTtOn5N9nP9Rk8/S5Zm
	c64xOupWiqj1Lc4S+/d1ubGHnvLce54aolovpMRchd/4sek00JwxpYe8wZesgUCKsmQ6EuRq9rK
	rJYyBvoOLZ4gPuFEtP55Ot1fLmgAE57DeEG5eROf72YUfio6ZULewJWsqhDsPB6mHoPPySxI4gz
	JuatZStPvLtGi2n8taf61oOggq2Sxe8hRzawTB7fdJM7qCQ/U7DrL1odn5VAg3Cn5mpwGkaom/O
	Ua4uaS+FqLzdf4cnTp2L2hxVq85Il5jhkebQdEP0IpEWNqpyt+8HHJD5nv6w1PxQ==
X-Received: by 2002:ac8:59c3:0:b0:55c:c7ab:4445 with SMTP id d75a77b69052e-55eab59ae2amr41712621cf.29.1797117475928;
        Sat, 12 Dec 2026 15:17:55 -0800 (PST)
X-Received: by 2002:ac8:59c3:0:b0:55c:c7ab:4445 with SMTP id d75a77b69052e-55eab59ae2amr41712161cf.29.1797117475498;
        Sat, 12 Dec 2026 15:17:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Jesse Casco <jesse.casco@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jim Martin <jimmartin@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH 0/2] drm/msm/dp: make the eDP 1.4 LINK_RATE_SET path work
Date: Sun, 13 Dec 2026 01:17:32 +0200
Message-ID: <179711279320.3092400.6333952744805607528.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261120192050.73315-1-jesse.casco@gmail.com>
References: <20261120192050.73315-1-jesse.casco@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX50hDQKybuCEQ
 1NajD3mQwDkhsx3NRbjgcU6nxG645QCqWL8D0Ceiz77DvLv+v30JS/M0kJkGDgvKIMHbYDaQ4Cz
 1DIZglYyA5wkhdot7YrDZ00iCYC6Ttk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4P+abfwaFL/n
 yQCTP+FZ/Kn1YE1t2LtJnU8TMQeyE0EwsUjF9yJOrKOqrxWHnTIAdFJOCBmDNLH6o75tbHyJsVn
 8gHfrT61LDbN+9ehHclOe4KszX7l4cpqQ+lFb/G8X023j0SzzObb+OUrNK1CiVPxsJiYLqfhIOD
 nRrE6rdwvGdf2aBrRHyicARglXML5lSwQGaANDaAYjpQ1FBLIsy7nXdD059BuCiDnfmCGfcEb2f
 ysUbKMnt1fSfMFOZR2+KHBIiqsYauiOGWb6uWCSdWJ3CLn6XZTMNnUJk0kowpwtyMwubQuhTf/M
 x4Ys0JZCFs+Ina4lZ4eve4cqbByo2iFnU2S56u2jXDfwzDXXqiC+knE/aNe6f1xvkF2l3uwau9q
 S3Zpj9rgChjKQGR+NVpJm+Ptgq7wJ6hNW+0kWbxg2SRffh/BiibHnUyTLOcDZUPiD5UWXZ8p1ZT
 F4TMtBtm6fflnac5oow==
X-Proofpoint-GUID: DV0NHJED7Ov2-_R4XtfnV4MwvFGrp4hl
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd624 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=uIppsyHjneb0VMsMqn8A:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: DV0NHJED7Ov2-_R4XtfnV4MwvFGrp4hl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 20 Nov 2026 14:20:48 -0500, Jesse Casco wrote:
> The eDP 1.4 link-rate table support picks a LINK_RATE_SET index in
> dp_panel, but the selection never reaches link training: only rate and
> num_lanes are copied into link_params, so LINK_RATE_SET is never
> written and the rate-set fallback branch can't run. Patch 1 carries
> the fields through. Patch 2 fixes the fallback once it is reachable,
> so it stops at the lowest table entry instead of dropping to a standard
> rate the sink was not told about.
> 
> [...]

Applied to msm-next, thanks!

[1/2] drm/msm/dp: carry the eDP rate-set selection into the link parameters
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8d3101f5849
[2/2] drm/msm/dp: stop the rate-set fallback at the lowest table entry
      https://gitlab.freedesktop.org/lumag/msm/-/commit/57194293016a

Best regards,
-- 
With best wishes
Dmitry


