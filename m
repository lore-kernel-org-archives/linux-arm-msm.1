Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476787;
	b=JvQuEBQ8Lkivjl0KRipIt5IgKcdEI7xEP9+fTkPXP2gutl8lg65xqTIODHMLw57cRxs+
	 4qh6N4J/cAp1LrxHKLRuLDylLvuhMC9tv2XYaSaHPNf9mTID0SKROrMBve9iF2QEq2/PU
	 e9iMzHqkwA2rnX0mhD9nkoz/IRLc++65pzAZ+UMTFjip5aZBQyD/NEOGZypCFak4gyV9n
	 XEeuyFuFAvwcwUv5ZQmYkWhfyUMjsTS610Zoxs4trW7rCrjMPteKC9y4hvfzMbG7TCeWO
	 S/EBE2kBscSi5ytulUZFWK5K7jMe5nB+6F+g42mcoXBFbJEB01m0Gr3vD24YYYruXxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
	b=aoUxIk3z1AwNW5e/fhhB49EZM7M/eiR0vcDDRzaY0lfK73Dl28C8O/fBdHYImDND6pIX
	 EfBeNmYNPe5pREBbNhVHAkAlobME5pn+palWBtICc21NTrXvAeZS3PIpiztWXCl6Ns6yj
	 6Wcx8wj0QvovkhE1nTTOKl1nDB5MoPbjr5IZmnx/Qp/UxAKB9lbK6c1YtuqEH8fvcK+ef
	 lqZH+ryyRNWAN35wgx0tufqUEKYnO018kb2msqWFYHNDh4M2btILHdpRoxf3L3BX5Mxw6
	 439iTWnVLdzJYM2yi4blCZjeqsBK/aSv40L/GV8S69thRY7bxJKXe8ABQ7uz7a3D7ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez4ffxwr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSyW3dkY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F04606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 16:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez4ffxwr;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSyW3dkY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkaU63664707
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 16:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=; b=Ez4ffxwr/mGoi7bV
	Da8BtotFZtPinqRXuBhB2q/j7wma137ZNJ75Asw93QcVm2Rj829mZgEvWHI3pHUz
	XuHBYQfrYr2X+1Ji4m+pVr6Lo7h6kw2ti2GumVTOr5VFYTJiiri6bBVNTTowA+a/
	FvpYz1kKpdyF6wDCPEiN/eMOzN6v9xI0DZ2OoGlzJID/zW6dc3cdc4mcIDZfR4Pd
	0L68yCLFqHTxvUKs6mnSdGiJW6YYrfhriFatyXvjX0lZcEYcJZaNiSyiQHl9aPTe
	/ByWPDzp1Omsoe5x9N8tpHmOrnHRbuLpJhtgoyoV9r4yZQ2I9i4gkUnrnWjZ0RTP
	rv8H3g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0wvd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 16:53:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so1115628785a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798476785; x=1799081585; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
        b=PSyW3dkYVqjdmzgpWDsHxMD6fQi+75FAz7s+WDDgFpofuM4DVHf5lBTNcaPIK+/qDW
         Y4QI8XVwMFWRtb0UhC6tRW1mm0uOFAiKayb2kw0ryYZBAeS4q0WP5eLctNFn8Dnao9iy
         /SQBdc/qhk/s9l809aLoGRzOnvjI3cfDqtiHPFohdBFwel3IfeOS1ix72MtHtSv39JTv
         /2FDiRMv4y/7w2xYtZS0PRr/mq5T5NEwylfAHPkYqbZmUPVl0d6VxmM7v5InEom54Nwk
         grA3ltUKT+qnuJC6RlHDQRLa0IfeoSuohAaae+dPYEMdp5MSXtHOdTIAJkOklGcRNUxr
         dxSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476785; x=1799081585;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
        b=i9rSkTOsvksqwOlysMFN0ZUbja6hygce9TsG74WcvPl2X5QTQnxdM2lW8McLepRZFX
         ZAOLD8MS67iMoABqNTBNwpVifLtWyjZxndhImhgEc39vzlJt1VhfgfZYgAiQB3K4JuAI
         gS8ETy9qlOk9cqg7fJegtKzJCb8fjjmzeP1Pv+CHS8UMD+og3KDnSuWPjamSQ3/7G20o
         9BB9i60d/M/DNALkXjnWDHjpCdTpvMYH0UdTaXAHAEnhavcxn6kQ+M1vNufSbF5z9Sgt
         T+KVBbf+Ue2Mad0w0lXkBOAGxXVyAXVi4avhFzhBcmZ/7AzWcOF9rQoiAbVYugqukTCO
         4KJg==
X-Forwarded-Encrypted: i=1; AL+hErG/b+1EYbggEU8n2uRj3+Fd0lhjASjo8chQHQGqcta0u0ZB653uGRlj2NCo5LJnNJ4jMRLS1Gs+DmtFwHeG@vger.kernel.org
X-Gm-Message-State: AB4q+uGr8DaurhO0ROrlXrN2tZ8mb90bZpCdHvWy22WK0YAOsqpjjbuz
	Phc3yMnEWVMjnyssV8RFtZ7BscXLCtgA0987XjdEGOi7yYODGfHSAtkMuzEMGoUwo6eU0EG2Ybv
	NTDxvGWQea3grmA+hOMlPFgzGyUg550jZOAQkQIKH3mGb4g6rceII5BQ6wIZzijG9TxUt
X-Gm-Gg: AZFdTZc88veHABvwdEc3hclgPXdWiQpLsD4qsK5NfW34cQGlnMc7czdPJ/GfNcyRzYg
	b4pUrPhmgqhbXdGRihkQlFlCsDLBavk/2C4lGdx8C+ua3ctdqdrFwbS66HJyjvx24Jp5WgwXcYC
	jiIanxAelxNIAvEVG5u9hreBXXRNa+8VWWpEyD3HP5AzUsb+WbRQGZOmwfNW7thE56mhER/oJXs
	1g21Wgas9UyCn1IJYImEbNshRtv2dQXiJq3h3kH6ZYm/vSrk+47J/WJKQ1G8UQeRcaQAGKawJSk
	M2QOAWSlaGqURQcP0YBm6fOX3AmnnSzltMeEDYS6oE2Jqn18F0ibtd0EmMYQNUNUT4852ty6iko
	12OhWPKwbdfZiQ6p19rso4tbtlYmM3XWJbW1e6bEcDGKMQQnn8AbM3qUbr1Gk+H6bgrqJj4mIw7
	9FprMhe8kh5hgl2Xg/JuIf7m1mLpobKNskfbzcYXnlPey/edH813GGnKNANPhxXRedCaKTf0PTM
	OzhDQU=
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id af79cd13be357-9562c4db86cmr2770765885a.74.1798476785416;
        Mon, 28 Dec 2026 08:53:05 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id af79cd13be357-9562c4db86cmr2770762685a.74.1798476784927;
        Mon, 28 Dec 2026 08:53:04 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm35413626f8f.11.2026.12.28.08.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:53:04 -0800 (PST)
Date: Mon, 28 Dec 2026 17:53:02 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Jianping Li <jianping.li@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] misc: fastrpc: add UAPI flags for extended IOVA
 mapping
Message-ID: <azKT7rGR28l-BUPo@tern>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b3293f2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=G1Z-9kc-5AjfLdkYsBkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NiBTYWx0ZWRfX8J7bX4rUX+Vb
 Jy8p3qhBFaeMBBBQNKUC03FOdxo2Wf3yRosxY/PHIe55tUMyGy3yAwC1nuFeEnAvmq7Ka9GUiyL
 cNnAFof9W77Eukn9BoiqgUo+jE8YYsx3orzhxFN5Xmlw+tlQw14q9/aWQ280xLIndgFyb0jRF0m
 uFCPwMOR0iP8cF/QCeehFHyGEqfETD+WBRnmJrOoFCGi9ZMk2bhvWFpZ7n2VpepQJCF4FscRDAs
 m3aLZZkk1gxmKk8tl8tMvfNYLi+xtJ3RJxHnSRpNFWQGThF7mGmDcI41p9MMn4l/ijr9omoNMxi
 E++Z+YwDZP7XqvANwKr7F84Tv0Upev9MRQg1JMfR44hXlW+GLsD3HsHUsj34rpE+pX0rR6GBTfz
 P9Beqc5Aax0S+LqRuuWCWE561IcFpDygGcOZQc/Ztuc7qOmGnotDRK06wBew6tf3/lPiorqt1TD
 g01qAOF5p9MsCeTIFVw==
X-Proofpoint-GUID: TAnF8jq0ywe3piLicyASSUEm9EQiaNCj
X-Proofpoint-ORIG-GUID: TAnF8jq0ywe3piLicyASSUEm9EQiaNCj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NiBTYWx0ZWRfX9VP7IC86dNV2
 sN+3gFqg8gwVlYRt01bIPQY+4w0+U2WqeHWcOhGr/5+cNBHO3NE/uM0F7ocFrufFZwidW4vxUE3
 xMKJkvMVXVZl2vV58geptceZgP6dIzc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280066

Hi Vinayak,

On Wed, Oct 07, 2026 at 05:07:51PM +0530, Vinayak Katoch wrote:
[...]
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
[...]
> @@ -252,6 +257,7 @@ struct fastrpc_map {
>  	u64 len;
>  	u64 raddr;
>  	u32 attr;
> +	u32 flags;
[...]

While rebasing this series on v7.4, I hit a conflict between this patch
and f116b7202308 ("misc: fastrpc: avoid duplicate DMA mappings in
fastrpc_create_maps()"), which was merged after you posted v2.

Both add a "flags" field to struct fastrpc_map, but with different
meanings: v7.4 uses it for the internal FASTRPC_MAP_DMA_HANDLE flag,
while this patch stores the flags from userspace in it and compares
them when looking up an existing map. The two uses need to be kept
apart, otherwise the comparison defeats the fix in f116b7202308, and
userspace could set the internal flag.

For my rebase, I made the lookup only compare whether the maps are
regular or extended, and only stored the two new extended flags from
userspace. This is only build-tested, but I can share the patch if it
helps for v3.

Best,
- Loïc
