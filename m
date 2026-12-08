Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749886;
	b=qyfe9Ioms8mmbpcFW+LJiR0KFPhL0MEcbnWNAacYyEzosDwKSLfzcvJJ0okQGm/0Vg+w
	 0k2MTsfsfGmn7O4kMZvg3yhu5meQBbBeqWjX+7xY7lM8flrDe4MQKJeW1TTOLv3q8EFb0
	 ntDlzL2O+H5HoAI7reLjSudyaIOc1j/isEk7h0Cp+oZfkqPYdwR8u3tQeJn3Bn3WtZglr
	 hcoJP6aoq9jpJoGI6hU1V3p1kGOGzqxOt9WgyrVavr0G74LHZoNbuw+CZBfzrPQ6rXd6y
	 DksUOJo7nJQh2eLkgFwDs5zuyez0qj45iW6gwnPrRsLgrk8bV3TBRhcBP5opPaXWxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=goKNUqoIzN+8MMUBxZ7r7urhGzepi0ROPSkWKJ5U4Zc=;
	b=0XBHx4qKlw4iYmReiL85GfxkrxOFwrYdRyzmGhnkPRChlypiWwvY+Loz9J6HwEjaGCKL
	 WvtEl1OdQM2kRLiE0BO2f0TkPgLmM/LtNwij88jloWZrHE8SgRNtloZnN2KF9mn+z4vuB
	 nLv63PAFq7Yjgln6uT5jqBqZexXMfrD/Qnjum6JZUKola/46s/IZLgMYJWdWG9f29CYOk
	 QyRLJS5lihcMV7A7ltM2PXKVXrZcPKtD0JrVkFY1Kz5FVpfKwpNcs7BqwB0JdRAspIJsz
	 OOvF/OrpvjtSdYfU74vdg9C6IXEK9DXsJ6bO9XM11LOyXbepxD+kflKzAFDsITJjmpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JWzmxfoV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gj/TmgIp";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58E9606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 17:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JWzmxfoV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gj/TmgIp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8GEsLm637457
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 17:11:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=goKNUqoIzN+8MMUBxZ7r7urh
	Gzepi0ROPSkWKJ5U4Zc=; b=JWzmxfoVXDL8gsTf7/4tdDEEwK3OX7fTCUp2s7/v
	M319id8wBYt8jNmGBhHJJhOYGuxPasc+gS16KMjH/46CFAdnoMhPcI51Seayn6pM
	i5EUkF3s4rt9imj0J+ZAStVjhKFmWUwFySTv4K0HCC3tdcGKT377+XndAdfhh0Nv
	yXRBauuG1HwXsurKDKeh++jUzOtt67k6ZHmgRKULl1EiW1HqTCulmMEUxKUHvVAn
	osCX39YOIdRfVi5wyKi64YCBmnaodlrBkt+fxDfL/UO8IhCqI/ShcmoIbTbnaXoZ
	r4uOh35uV1FSgQwpnIkq3I6cwKcYuqzUFRNXxZzEvQ+9Dw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekav8w7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 17:11:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so17325785a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796749884; x=1797354684; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=goKNUqoIzN+8MMUBxZ7r7urhGzepi0ROPSkWKJ5U4Zc=;
        b=gj/TmgIpYHEWnNH9ujXPU4t2MYwO/w9sVvU0rceMctjuTEAestplR2Q8fZvWRqDdGb
         O7MpePrBPLhMXeDuNfIyT3zOI/JuYw2whXTMjnCo27hC361km1Am1+yljtprinu2DG7h
         imxqOem6ZBBNZGcqoKnW2XNFaDjv1SMgtxs4x+RylK6jghsa+LJHLJ9EhRmt5Icp5QGG
         su2l0igENuOCOcFsXHttaqeiUzjrhsqePP8TrQSUfBxRfE3owaTxD1lzr1oip6XElFU+
         8sy6tJwXK/IBTyx7HOf2EKSMaPNQ4Z9ZZukBQSartdpqNWodwWMY4AQIRwfc0CPOexQC
         HRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749884; x=1797354684;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=goKNUqoIzN+8MMUBxZ7r7urhGzepi0ROPSkWKJ5U4Zc=;
        b=yRTpePrwfCSfb0hZGGiV6EuepAQJGVDB0YSnrBXbN0yUYPdBvhfhkT+Hb+q4BjzKHr
         2qR+V9RA8z0rjlqD3iwAeNKrhigdAehuZkC2/WWkbAa/VDrS1Wnoa2Qjr7ctQyW9yU2Z
         BE+2mJlLKchzohJ5x731/004Q7g2Ybv8vfKdIqf/VdRm49O5aIWgfA5ePsqDTjm5507V
         7Ku/hbdBxaWzE2/t0PqrD0yYA53OcGjNuX4GN5d3rp5zJFLDkPNTZIpF8Aotfd9Dg5+R
         STUY1bSxT3RGmTHZ9LJV+dhFkSX8GxgBtjQROrC20xcbwMyQVKgFiJv10+4z5u02pLdx
         ApIQ==
X-Forwarded-Encrypted: i=1; AL+hErGN/YB29BH5Gths71BIAK8j1yNefKfu/jRtBkIQRH7EOqWA5o+VRGEFQ/7rrgCpBoCTXqHVsBVfYafH+a5G@vger.kernel.org
X-Gm-Message-State: APuU4Z9oBvHhHyN4IkEctrhV2K1gNhEIA8i4+NFK6UJyjCLnV9et24FG
	gkun6fuAJK/YF2WXRfAET3ZlJuga2WT5n/FH0ioXXuf+5QT10oXXafiTsAAXBlDi1AcCVitw1iM
	cYli3YsZycJL6A4MbhL068PbKgirGBKkixBH/x9Li8fMDnfH+7trcsOIsUu7dQlgW+lc1WoO+y5
	4U
X-Gm-Gg: AZFdTZffOu1EvoYBzmii+8VE5Z3A1j+fmipwjQ2KBixJ5GBnVBHH8G7uSAkbwUb1yQ0
	4U99LmBvJU69adPSwg1x81yxebaBZWOaXRbWn4/BHfyiE+RwOwpMYFf0uz45w1Nybt6J8ptgoz8
	6BB9sb8EoYrblNHjVVYqKBpF0g5wvvEveV9veWr6CBXKgAdHMBfTaBRAFRJ9xy70ZUv1b2mH6BT
	ypi62qMsbcv4SZbK3Sy6va+oKqqUtbSAZ95iwDTCJknqU1V9GGMbS5bg9Lft8/s0S3/cRcVS3r/
	FzuYwqhFJipUHrN35VghrEK6d+q8qR8HUGj0iozybNmtB96QbDBoHEoIOpnLfwmJ9pPTEPLWjoP
	O1Ip6OBwODnT+Hmar06R1RtC8/Bczx4gnW8seL7BjKUXVMsv6hEeb9ZMGPwU93hWjmYyV6neVXG
	8ozUSyt+a/Hnv6/v7dwgY62Kg7PSWHAKy6xVwwAB72j6fjU34VOyeUssTdH4k9
X-Received: by 2002:a05:620a:4155:b0:93e:c12c:f128 with SMTP id af79cd13be357-94ac2ea260emr36600485a.67.1796749883802;
        Tue, 08 Dec 2026 09:11:23 -0800 (PST)
X-Received: by 2002:a05:620a:4155:b0:93e:c12c:f128 with SMTP id af79cd13be357-94ac2ea260emr36593285a.67.1796749883113;
        Tue, 08 Dec 2026 09:11:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4619342sm34443e87.67.2026.12.08.09.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:11:21 -0800 (PST)
Date: Tue, 8 Dec 2026 19:11:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org,
        open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] MAINTAINERS: Tweak Adreno GPU file paths
Message-ID: <ff27ozffooz4it3q5zzyerrotbqxt4sxzyvsgr7czgvhy3djnx@kiu676t63cl6>
References: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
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
In-Reply-To: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfXy1Vnc3bbs3d3
 +o0Wca2ZdFWgs6Aa+pApXTEi+jaUgFSXqBK5wBZxzrpW3gpJrFAU6Arqr7uZDBOKOeeViM9J1Me
 NdrPll3cR9QDyXe6erLID8zxXeRqJKtXNwO+TnO1k2NCQ1cr67Aw7QAhXJyMrFfoMyain/l/KIV
 LQzJXTPHKx8F197H7D/ifc8K8dx+KH3fwIMY75tWQm4CM9xXxkJ/6ia9IJ5I83TOXGrDRFr4FVe
 HHgPtz+oZAJHwQfmvcJ+ZkXZwSWdpElL6bp+aORECoOhgFqmcDLyM6du/UcAaXXgras7y7U8U3E
 AEdG5lWMpfB1GHcmKmZFd6SD0SFCwBbHD5vP1nkhu7ZrULbln76VmtvcAdIzHpmVflsxDt0Ea8l
 2U4Ytbn6uYtrgr5qzLhiC/1CN1+ILpgIhuOQpmQZVTn2f2PVX7TKp6bdaTnjkCY2+OZsktnL6M2
 Kkqb14dcwFZD4lu+Kbg==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b183a3c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=n_wHnXSxzLCoZsUznpAA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: V3S3SPcaURHwNqH5hKeTksstghP75dZ_
X-Proofpoint-ORIG-GUID: V3S3SPcaURHwNqH5hKeTksstghP75dZ_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX0L634wE6UBf9
 QnwrZXxUl522JN6/j4VXqoFiWcQYD9xLUdcJPq8ZnRT7JWHnTDF4INoWIqTlrmqHAm4WFPD705E
 BVCod2hdqTPHA2aBUsdr95HAafJIhSc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080061

On Fri, Dec 04, 2026 at 11:13:22AM -0800, Rob Clark wrote:
> In particular, include msm_gem*, msm_fence*, and a couple others that
> are GPU related.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> ---
>  MAINTAINERS | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
