Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519610;
	b=PieA7/qircIiuLw3lOxotHJmvztHZRuYSVfcDmx35+riKkjbxTkTlsi3M92qxfJN6iBW
	 V8rWHu6pYST6ci5XtK0TzebjcyU0twQUKeDBDxbgfhxfBujbGUt4kAExWxDHn1lJpCxbt
	 65VxiqBkkdUIV8of0O4WzxJvgk1tDtbv9dMT+xJP53oQ67FIGVjbWf2j9GxoQ5ajgXDWh
	 QqJQps9bywKF4WzkYT2D/lMkDcElcFbzJ+YhpLeaROjm7xzK1UjNs4/Lfep7ioPrlKnEX
	 0g3n3yt5zzq0LAbjnf4VA2pslGOu1kYLXN1hP8sqNioKsOn8LIASps58p86D5mNTFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
	b=OWplGuSA6E51Ri4FSsISc+jTfJtyLN+Tiw0MOeggFcnfLKGQG//fOZtVkCgOoeOgm3em
	 edBzVU2A/nRlz5wEb7HLm9TMH3BD6gxUqnM3FTKIeqSopvlw2LX1YMlsmqyEqXsKrnBsY
	 UP1SolxAXDj9iNsWprsw7kdSN54SLlaUNbXnqp6cGXN+/9KFgd6UhLas76EhXwY7EMtbV
	 bn6DDNp4ZW7ee2k2OTseLzDgz0P6QWYUXKcDCz0Yyp/MdkR1wSKO6A/ZSucheLGCB1rPp
	 5pXgd1q+loZ8UdrcZRaO3zpx2S3qIFkQm6mXC6EZguvMvEHqmnWAQZRLniZqV2PVliQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B1LEYk1T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Zf4Dio/y";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75570606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 01:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75570606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B1LEYk1T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zf4Dio/y
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5NaIXX3117366
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 01:13:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=; b=B1LEYk1TXlCdYfMS
	BoqRgM7n7zc9o6EJs/UWL2ha062WBB8pxoC9MONt5N1BmVuE3AnHfP5bc+67BpZo
	8TeGjO2knSN2fXL67csRRUNPRNMZ96c8Nnq3XGCWsKI94SbVqAcfypGWvcpUQNIy
	PZcn+UwTklrIisSTjKP/Th5XKWRqusw7IX7dTasfm2UvhImR2Skc4joqUpqBMw6a
	2ErwWAEvAaRnfyhna6mbP/eizkmICW0tYzKwJO5/0WIdMZoMIbl8sSu4U9aVyBnR
	h4579WlAm13IPNJjE3D0eMSb/0dQ4sCypxQ/rt1rCwZt3gakIb5sbDA0+i62SuH2
	t24E0g==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk52gwq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 01:13:28 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6755fef4f96so3571965d50.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 17:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796519608; x=1797124408; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
        b=Zf4Dio/yRkiwdam6t4CEmdNHSqGEWJ2jeXif1BKAG/UAbYWZfN6E+MMsCjrYCfsFpp
         51HgRm/BzekK2t11cZkiTdtH3JuFIDy+H7+34fYBVlu3/ij0Dr90DFwbHYA7V9A9GZ84
         1BWzh+F7s4aNJE4BkqM7dBt+yzhkfWDF4JyWCpt8RDezMqAdHp7xe4v5/k0ehwp8m0QJ
         UFlgruaWMOrqRxSK7dSEa5Z7c7uD/85Rffv/mDK0k0k3mw8CVURXOanuen/an+lNmncT
         GeJD2OO2+ojntQ7jcFZpoas7lRuTZe/RkKwJxynHohdlrtqiQhBB6Zsh+f67ZyEhVEuO
         sWiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519608; x=1797124408;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
        b=s1M63KLUk2Y4o/Br0u3oYvP1tW+FTXUre8xWBFYCoViu2/37yZjdDf9fiwxNzAAeO7
         aK73FyjiM8jXZWXCyUowYHmzWPP5Dm5P5+1iAB4KXqXiFUkZGOu5jkk8ta5sO0in2fQ2
         JtpZhtrICleko8HvvvW3bHsrosXdCBdjNEAIFgAiO4BxBnzTyMZWPKnFO2YcdCgqFmE/
         IrPM+UNcIZeBBU3JYEonDkNG2TFYlDNSl3P+JI8vpzLWgA6ltv9llF/veb3ZYGbkXa5t
         YiP0hjr2h8OyiEEhNLW/eaNBsO66NsfWObUv6lGT4JTETrKrKLjbZkbv9OFpLjynkseu
         cwhw==
X-Forwarded-Encrypted: i=1; AL+hErESX7gTknnMzWa3AqS75RCKLFdDugym6pEBk3qzZoW6ydbiV88T31ysAI46NJAS9K63Yyoyae1zCz5fgFlC@vger.kernel.org
X-Gm-Message-State: AB4q+uFGr5PXyej8iy2I9VkBfwG6LkD/GPppYAoZiA/X8sgDbRGrDp9Z
	mdOGsX7N1j9IorGalNYPD4vNUTVSOxeaHXB0fUmFdP53pijCOM9TFp/4Ja7/4oBn6M6sqWXzLtt
	kpGTKlruN/VVLbjfxOQXbe7BNA4U0/HSehn0iZNmUP64f75UlZqeBbPg0/0PLRbgQm326
X-Gm-Gg: AZFdTZfQQpuFEJl8ppE+zNz6bHMh6YM2HwvBXnvCW4tqXZrkf6OPZrFXhMBGvf9c7En
	D4Aq+8shDL0m0Zu63o7SB5avWECOlohTvVlt5wgsj9KOarcqbF6gN8rhp2R5CZiiUStxC9ExK3A
	egmFHQ65amxZXBRX0Z8TdqE6maq0Tl8maz3AAxraXbAlhRYa0fdKLRAN721aOp7nVHs5TjUmQ4l
	QZrUu1Y1D40OaLNJ6JIEebiSHJQa0rraY44+tI1AoqDf/4OuKknK2KUPkaOXghAEsGrdcXA5KF8
	xXYkCqRS2c1Pj3P6RjtdmAkr/hrgLJZcI17SzbKvrASK0HsjOrJGr9gBCQ7+n60O8k6aJCaB+nP
	i880OpPzN8GdgZCdWLA+lR9EoMhATxdCIBFCmZl1sFxBG67gs0bcOlBvLy9FXqAxuf+vvDzgDOm
	VuBjTol85JAg==
X-Received: by 2002:a05:690e:a44:b0:67c:6d5c:1a1 with SMTP id 956f58d0204a3-67f6ec641a0mr2354666d50.22.1796519607771;
        Sat, 05 Dec 2026 17:13:27 -0800 (PST)
X-Received: by 2002:a05:690e:a44:b0:67c:6d5c:1a1 with SMTP id 956f58d0204a3-67f6ec641a0mr2354639d50.22.1796519606846;
        Sat, 05 Dec 2026 17:13:26 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0779asm2672253d50.13.2026.12.05.17.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:13:26 -0800 (PST)
Date: Sat, 05 Dec 2026 20:13:22 -0500
Message-ID: <03d3e9a6b433be6efdc0ed8841c03574.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Ian Rogers <irogers@google.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop
 dead eDP check
In-Reply-To: <20261201174206.1431879-1-irogers@google.com>
References: <20261201174206.1431879-1-irogers@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNCBTYWx0ZWRfXxpGYX+oyLEgx
 HSRpqlQzbTAXONYH1QO2Fqrt82NBNQ7BJ/48G3ARxrykDbX+Nr/3iCHVfkebdJcI+HUzHCsaMmV
 xYTqpgB90PMERZo7jQF82Ac2kGfwXzw=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b14b6b8 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=LJKu8t2rbkKdDDFMqM8A:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-GUID: Z_AHDX8XBsKi1Kz-JxB8uzTOXrcFGwEz
X-Proofpoint-ORIG-GUID: Z_AHDX8XBsKi1Kz-JxB8uzTOXrcFGwEz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNCBTYWx0ZWRfX1KePrXbDR5b+
 NJ7wR1eCI6vzQN98IluVOKZGND64R6yPAgc9RZDNxo8P6Zf6Ma2/FS84aHkpqcdg4BhLbOUHdwL
 pKSlL0IIKN82Ta49sdsxaH/oEozTVwRXd3it29oQ522+UsYHoGhZanhWKHsYUxAsVXpfz7oGWZn
 op8GsjiH4pzLKbVk2ugbJyzX0WaxRdO0FZnfQaBKEsf511QySd7Sqcwcp1KDyCxSKlQ88JIu8J/
 6QU83r2sSbbL8QAiN6X786in6/iT0g0u9w4PfVedmFMVhTleVh+45QyFeouSk38Qkf8PjEKR+Li
 pmws0qlPLPPX9sjm5CEmE/3aHoLSKLfOUsOXETPLtPkT3aDK49WXnuEBmPwUuTHY96gtVoGuPBd
 f3Mf61IGVswWC5GYuJX4wUlgKdlHwMBNtcz5DuphP5XGj/Si0pw71QIrrbEkQx1Tav19FGk/92P
 /4/kmuRUVdIngt7nCiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060004

Hi Ian,

On Tue, 1 Dec 2026 09:42:06 -0800, Ian Rogers wrote:
> msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
> enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
> parameter check for !dp || !mode_pclk_khz || !dp->connector.
>
> Today neither check can trigger because drm_mode_validate_basic()
> rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
> dp->connector are initialized before mode validation. Keep the guard in
> the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
> instead of -EINVAL, and drop the unreachable check from the static
> msm_edp_bridge_mode_valid() callback.
>
> Found with Clang's -Wassign-enum on an x86_64 allyesconfig build; Gemini
> helped analyze the callers and prepare the patch and commit message.
> Compile-tested on dp_display.o and dp_drm.o with LLVM=1 W=1 (-Werror)
> and -Wassign-enum; not runtime-tested because Qualcomm Snapdragon
> DP/eDP hardware is not available.
>
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Guodong
