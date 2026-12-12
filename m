Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117492;
	b=dQ+/ErhA0GaXjzRldruXI7VdThMQLZbmoCPM3ZSYaGWxDzIDjbJWAJ2KxUQoxd9L/c86
	 Wfj0PgZUL6SNkly6Bh9YlwCeopcapVfr4W0dvppAldnh9MPB2NsJ+7qTiaLW/DiQsFfV1
	 89ucL3KGjKd2pC0imTwkgEO7w69XYygZDlqmelOlsukMxpjW3ZeFOfgGUGV5eYQaDSNWT
	 yOEApgld7y2Bzm3bxwlQzWSGkKBu3SQ0FB1a+sLE6idX+ma7epPpOrtFpRq9V6oA6ytbL
	 DS43+c39Q93v28B7pNBZ9yCBzr2NFd3m4FlN7ODmHLcKvzNadZC5X+a1KDfveznCo0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
	b=yHzfrxnIiFEVERICmRiuVb5ilLD7IDUxW2cpl/csxGHsHC845jo30CLOwkqKQWxGIuKC
	 8cpO/9votnMWGedwI4DHcq3Wpg0QFN3B16tyNTS59VW26F7AWN+VXH5gKcBr7hwYVqA3o
	 cph9/0+GdEEle2KEzX2kB1dr6ajBHz8j6ZnQeTYweZ+aZ+Sxw2FkRp9JgUpJ5MqqU/cC8
	 nPdHbxJ1DUj+SdRl7UkJvGqU0lA1n8y8rx88zMMbBbq6whMbSZdEE8RbtWez9tWg1UTD/
	 reNB3V2tD6/AtxT2A+y0oTOgYeVYeMPNzY82whjXJxKe2TOzrk07mnz4+ksFsJ5hINw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JCDMeS94;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPnG3ffN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488BD606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 488BD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JCDMeS94;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPnG3ffN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbVBE3105844
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=; b=JCDMeS94fqOSGBK2
	cmhWOAmW9SIQdrn1zleL0y7HnoY9Kws6rDcukOgJdmjihmvjymHpEvemm+m6N0yl
	lYVCOAmbJPAmx3Fv97TwbOXYUs7S5829PR5bgul811LSXlmRrELBa1D66cl2UZXo
	BbAbjwerFcQQRIchCuo4JanolzDe//13b1fyzq23n7HucwSaT5kBp8GiIp4IKLF0
	WeVE7IJ/uQoJ47NDYZXgaaRyeIUGVyRurrW/mp66QtWFrygy8ChnXyx8C4/sV00z
	CD8Q+fgTwssBROIlpHNG7n3aE78TUElOSRHSj8bq0BDAlHj/cSFD4SHRqwgPoIVn
	/7YAOQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnsmtf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e66b88b31so32853751cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117491; x=1797722291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
        b=VPnG3ffNJZS9Ukg7ovpLthcbEf9iWKDi0x6ieVkkskM3dO8iqFh55BV0YhJw/J8EOp
         AAErq0LJWu+q9FAd5iFJ1xyJ0ErUPn3ZLtvB+ZdWE4b3tzV0zTCMi/qPNh5Q4AmVozet
         HMG7j6XruXQuy5kUvRlPvHBgbIyIZKskWBzpcvLT4rJ+/1FsVp0kb2qQVeGvG36J7lkH
         /nnHWziP5xAB/yHteOKXrVgCwVyABh4+De/+RNY6pOu7p2grvKfKub0AFeDQUEWMHADm
         +gm4lGbGncz9sy1ElVG54N/Qky7pFMV5M+kWbqHKaEmqgLYy/Iwb5Se036ZnhjK1cJfy
         o2kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117491; x=1797722291;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
        b=qjC0ShPRS1i4C4xsESPWvaGW+UGKF8tfo8THjAZUu17Gi/YSU+6KOBJHhy63TENmpS
         J3fDFXPwh46lg9Hg0zmFUvX0Ca9AuYHAV1boxbP+yWO1rZ/W/4fKp9/DE6o+Rg3yJhA8
         P4rwQn/+QIKEtp+JtM7qXZln4bHrf7E71QdxaD3jTaIOlGwYbyNhimw+hqfuey5flqX2
         LVZrzs4W/TqPTfD05rsWwiodwjOLqZfeuZoRDalutr5++eA98g+lhT+k4XlxHRq4zojK
         1IJ1f1iJCqxBd7/ShBfWPbwxsH0nFF+QgU2J4q1rJ8fgdgqa2BeE23jwadmXkZ8BZ/WM
         qJSA==
X-Forwarded-Encrypted: i=1; AL+hErFcXEvI3Kyuh397cCvAsiA9yU6JMv/nUU9JFfMILmrrIkpkjCeNNFD4r0COmXsjh4/94lD07T9TMynxIBdX@vger.kernel.org
X-Gm-Message-State: APuU4Z/jOGlqEriqhJU1V4Jm5L/VHlfEQsL2FawwqlAeid3S1HwcJtRU
	fOSSoWwwdIHpdaaQ4Zt3RoV/qQ5Vgss96Q66MAw8jY+lfGkvWfRrS/tugxlAn3qx+fl1ZuUuDyd
	dteBSQwwcDhhJZfOrEoRB+6SUc6oFP8WoWFhkc/kSaKiA7YSODiox/pUVQbAbDR6A5TB2
X-Gm-Gg: AZFdTZe9QtCHEYFWPbVceeHSunbQut63g4pUsj+OFWlXpACZrQHei24PXyLkpHjTNTd
	Pft3F3PiDNtbAGED+D2W5ZHmaI14ao/TFLWau8KjnqPQeiqI0Ou/5yrzRRnoMU4R5Km89zIvEpu
	D2kgk04jpJPw05UOdtwlvVpukbgw3pxRAY6+v0HttpmxEpHK1Zjoh5sXD0LhXaNTXAoFQnr4liW
	oR8PbqHZZlaSVlrBX61Qt8+w0HhPp08MVGYC7yCo6cqQM7FpWnP/kDyy3jS7SlxuNdwvMGvmFM8
	V7lWfaLt7b/CMidpv+yExmxdDdpHggnOqkcufQGQNkF/8wkCTty995xCb7xSpCWNK+irlHEmliK
	bex/BWiLClw+8YPmXuFwy0KH8etKJ+0x2q+jAP1qN0x9NKHXHQk2UQspnuO5v11sEqG5C5brVvq
	uiMTBVGOcrFSP7wENAOwgfNPHjXM0/vrrFHMxe7RVoppFxQd3pV+nC/vtdBl21EA==
X-Received: by 2002:ac8:5e08:0:b0:55e:a821:3914 with SMTP id d75a77b69052e-55ea9de20b5mr44168931cf.36.1797117490679;
        Sat, 12 Dec 2026 15:18:10 -0800 (PST)
X-Received: by 2002:ac8:5e08:0:b0:55e:a821:3914 with SMTP id d75a77b69052e-55ea9de20b5mr44168641cf.36.1797117490267;
        Sat, 12 Dec 2026 15:18:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Michael McAllister <me@michaelmcallister.org>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dsi: clear the DMA buffer pointer after freeing it
Date: Sun, 13 Dec 2026 01:17:38 +0200
Message-ID: <179711279324.3092400.7708651581086411150.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179458248277.51880.11276326781897812340.msm-dsi-double-free@michaelmcallister.org>
References: <179458248277.51880.11276326781897812340.msm-dsi-double-free@michaelmcallister.org>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3UHJgPxsWx1y
 M+6CPkGzoMxida71pD99wlSf2NeFSVn12ReYGq9ftUAjA2FYmbUVqT5vlS2Ggj8iZEdSBCMeWtC
 sT6o75sQJ4ZrBZeIgWO2X404f4OCWO/0P5+p1zniTcs5SFnZCELjogO7yzjoFcGE+fFWtPXBgc0
 SWH8nkuvK1a/vINvhdgCFQDWc8m2ErT1uJh5f4KekE238qIjXH4eMERu7Q3E2t76ZBmHizA9hfu
 Aw1VrOaKjl4VGnwCNUNVAG4ILUf280DXii4sD4j+PB/tVltFjSq6Z7gW/sACo3txoiR0r7Yi6R/
 CkTLXiRr2sCOrWZ70T9yI+5GLnziO47RohXSXrpp0VLm+KJcTAiH8kqXhzc+Xd269rpAuS7XHHh
 98DMUKHE4VxP6JxWHlUZGHCEfV+tnMlcP/Vh0e3tEyF8wlEf3udEEM8veLZ/WzxvbP0xPrfyZcW
 2QZV2JHeQMItKfBbgdw==
X-Proofpoint-GUID: yC0xJZywr8W6C7eKEav455z5JWxLLgq-
X-Proofpoint-ORIG-GUID: yC0xJZywr8W6C7eKEav455z5JWxLLgq-
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1dd633 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=e5mUnYsNAAAA:8
 a=pM8hvCte8YNCTZOXfHwA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9PTyvsDh52la
 5geYplmSbS/sqI8bNm76L+I1x1xM79BNrFK7aH2m0s738hC92PAZGHVlsGusk2E6Qf/5SNfeG1W
 Z2aS/fe4dT8spJlXA+f8Hnv0ilyIpd0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 13 Nov 2026 15:08:02 +0000, Michael McAllister wrote:
> The DSI host survives component unbind. On DSI v2, freeing the command
> buffer leaves tx_buf pointing at freed memory. If a later bind fails
> before allocating a new buffer, another unbind can free it again.
> 
> Clear tx_buf after freeing it, as we already do for tx_gem_obj.
> 
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: clear the DMA buffer pointer after freeing it
      https://gitlab.freedesktop.org/lumag/msm/-/commit/96534b514f32

Best regards,
-- 
With best wishes
Dmitry


