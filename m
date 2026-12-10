Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911074;
	b=d4GSigWMT22ByyCxr7lh0jA8VFYb1Wm/arg3YuSdG0ZgWzftqechXW8fKc8XhHOjWMwa
	 OGSSk4xQQOgPYs6VP8eITWBxxCn3PhsN0T0tT2bUzqsgXNkXYBQop80Lhp/M2APFiFXUx
	 bUR3eUZOzRy7dnOITVeXmmn9tEwkKAmuu4xnP4yigtsN7I9Y2sTjig6mwsa464VYWnRri
	 qVPGOdCElvq/f7Fav8cr3BP09oHT5vYWcFp/P6TFUE8qTaLlZTO5n/8pOvHRdFdEOBtn/
	 VKPshLtJqAh654pMndKH12kFai3BS6odVP0xm0Lype8BHggdpJutfafD8DVvKp6SyPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
	b=YeLGvQ7jy/5SrJACYbRAn7JmNAzuXfgLMvldK7Yxb6SX6OhPtXv5Y8NEC55KaSUquW+q
	 X3Y8OXD62qmPTgnSAlfRSvy4sECe4N5vSIfeQn+bSGL3Yf73hri5tLPlDfYpd4iUK9EMy
	 CeKqV6FR7AWt6I3Hgv9m7cj3YHJc/BslYV55xmIkA2PuMaLksH7fogbC7xwWpvU6uWgmJ
	 iH3Aid8sqfbm6QZZjZGfBW436GW/EA/5x8bO8+My8lJnTana+8nQmQi+ytN2hVauBx3R/
	 DoQ5oNSHjzv+S/9BO2H3LbBiZ8h/1MPMdlalOak+ao+H0vVroCId69gewM4c+fwaCUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+He80Xn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDZAXrXh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4CB606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+He80Xn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDZAXrXh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAC4KpI4013358
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:57:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=; b=b+He80XnQfzZZ0CL
	tECvh23ECGvU9d3TJnJ/XCa4TEU5EWw2A4C6qHnRcCWwwoxVXfh34w1O8RHnfX0Z
	CJOS/xrRcswENXT7vZ4aIVbiqqrr7r0U9LU6p3LN3XwKEFbMgRG9iuKpMrnzh0Dq
	sC2qhrS5Mi6HK9w0eQWfAR9xNnLsnge3dR9pvwOV5jmudblgoiw2DtNFs5AceJKE
	Tu2TVr2XFSacsHeLd0+HcaWipiD/XqBo8zb5umUWaUlTtYiSxYURPeosNHKLYnB+
	H+oQ9gKdHpKII8CMdffQCqu3QICItbQdNF2GkCX5k48a0CfGaNzmFTYiMfIB/ff8
	bBeYtw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9pey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:57:52 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd972129so41564556d6.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:57:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796911070; cv=none;
        d=google.com; s=arc-20260327;
        b=C4rJib4XgU+boORA8s3wVxKOvz7aAWCKb0vFt5gu5XrJJfpYeGP52LgRB0vtdGTJPl
         D5yIWaxho2wMecvWo3a9lKGQiPavdjeBJtpaxYY2k0wCu+BW46er6ag1PEPXBmdj0ZKp
         MYSHQ5r86E9+oA2bbowjKL8XXjom8BVPatoKskNSPF2XcF/KupKvnNzPny24H0ee9sKp
         FZADoQsFzoQbgvqeskNyJJyoGkLrYkYY0iMR/JjQBXIvWnTzBlH7H+GSQCZRVmPL8iLw
         3hFT3Xt9ljFmQ7VJqPBnQFkTHIVXjCJinyDCV6SN9JN1auEoL63Vmayd48CriRe8u/J5
         XivA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
        fh=Jpm7Ad5PFsZFo2ixDaTEtHBumFH7cexKTifKgGZR20c=;
        b=BvHiQazKytq6n+/PiWROAxGuiDmoiwCv+6rw9IWR7jd9ZgVfNiyp4tTDNtB/65QOz1
         WuResQI1jPKYf1y+fXJRFLHd6n2/zLduB4V1tn0NbIjGqbRK0K92VbNwhv0LjQipzoQW
         hSP/4eomHo3/WkCes9Z51g1zuyghcbaOTUGGndzrnsTlvU2r+Zu0dy+6q6xLUlNu/D4t
         xqRBfrGmDqbVkjGOavQDzSU6YDiROV/yiLCErrXUM1IsCAs0h8zIDMhneU7mGij6rAE5
         URp78OvBd8vnw/8yo980LnKFqoBlwHwA/naHEg1YP1GtB1vv/o66p13/umkHeK0MCvDp
         IfZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911070; x=1797515870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
        b=eDZAXrXh0gsrzJ+rIezU1v3H/iH/qtqiXNSnAF9PUiok+ObE7xjaR8GyFLzDSK+xun
         EtqGIPe+VHcglpE7iYYsBnZm5iTG9q0F/B09kbM5PDJ1qYWXaxD+L5N30xRM722c0Mgd
         VF4bvr6s9iXGzHuSGiCwwUR0odCIcrrj64tVSnIR5N1+e+im1p0GqUoOBjzkis/Y+VuS
         TW2sGygc3VxChVav3fGWmvncSOBxtDc82CgwuSMt/N5jLwVwr8yEv+loXnkVXGODes2X
         CkVeNwhIEZnEMWTnRiP+t1Kbc/r06zT42avmuW4jxJqwfjTpnCCZple2h93tm0PkVKS8
         GZGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911070; x=1797515870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
        b=ThjJWuMczL2F+O6wHAU3IIIJ+wmEOkmpYwmtI8psLfEbckWPGBVekROkQH8XE6wOzz
         LrXZhrFbsA68tmKiJAYcaHCsjL5pQv22HOQUZ9TBCmwiWrsW2SGbLabaX30Dv4v8dwaf
         2RhS3+kCKcRyz4XRjnNnIOHYmYhIfz8h7PPTSaT7vcvlnNAJKywy/VBPVGQ2XQBNVZa7
         GuQyL5gYGsCMalssrxeCTvahxg285ftDvFKRKJhThee7KSasJ5UhlnlASPu1GwfyHDL+
         pmoq36+RTXkhdFSr0sX5WWPgPU0Aw1nZJ2yso8aPO9IK5InRb+BZJAwC5wRbMGxL2f8c
         SpRw==
X-Forwarded-Encrypted: i=1; AL+hErFap5Ov6ZF2vUyHH/05nO81MJ9g65vJlLzWpSE8hBh+1Q006wZXXJMUok1O0aje7OwC7wSgo0DArbg+apPG@vger.kernel.org
X-Gm-Message-State: AB4q+uHUGXTtJx1Sgf+8WEdWfhMgiJYfAJvKItihzMhmfFGe/wDyKWL4
	yXAgBW8Tmug3jCwv3y4pJMJ3i1l6LXBEGszouAznnjwkoCpRChVv4MF2HJBc1XrJwjfp8P1+d2T
	iwBzacLenvrvLz5SdillWiBWcL9PN4nTfaSA77ccyX6wNTlJpxSEAVGsXXJSlETRmTq4M2Gao+j
	i3GLCLJdl1OG1KNOvzU7BpC7Tx54gV8jZGdmcEANz1pQo=
X-Gm-Gg: AZFdTZdYaonBLA7zC1HVRU2sSWh7s5xrq0rmr6IWydPi6rmH9nu0n5MwGhdCqm/4jtG
	M4RdPZsed3TOM/Vj7Ogyip+UIqXUgcq9vc32J/8iPyNlMayOD1NLqH8N2/VoaHVylGE1WTBtfKg
	b5ntFLL90biMgOs5mkKesazP+okoYONVwIODv5XXh1Mq6Fr8KhaNDKOJ6jVcQk60hOihWEeUVaD
	PewmovQuPpcQASikD8I5hmKa5taZcRiloAQrbiuQKg66syfv4iWUal3aUZe6pFVZdXF99yWh/zA
	+jZgjaZsABfyrRwqiBZRsrWC8Jrn
X-Received: by 2002:a05:6214:508f:b0:921:3766:8301 with SMTP id 6a1803df08f44-923c36bb09emr92952516d6.30.1796911070253;
        Thu, 10 Dec 2026 05:57:50 -0800 (PST)
X-Received: by 2002:a05:6214:508f:b0:921:3766:8301 with SMTP id
 6a1803df08f44-923c36bb09emr92952086d6.30.1796911069581; Thu, 10 Dec 2026
 05:57:49 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210125438.1009023-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261210125438.1009023-1-yuanfuxie@stu.pku.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:57:39 +0100
X-Gm-Features: Aa3M54oliN4bt8tWklqSlvb5fh3_DgltY2zQKaKntFjK181wiRMKBVYsn6sKcCA
Message-ID: <CAFEp6-38B9TTvERBNk-Z=Hv6GD+Dut+L8MDXz6+KJtBfYLYEKw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: set vdev drvdata before registering it
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1aafe0 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=IevqP2JQML44671D0EUA:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: MOGMhC7wICvWioy81sOfiHIiIXuwBplO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX7y8NkR8Jkxhu
 RWTkZv3sjKZkr/fbbvXSHoqFjOn1nIQKdwKoZ4q/YsBVn4O0XXErRclFzDdDYjIC+4tdZyKYgqJ
 GJ6exPRdHFGaL0X3itIfPivcD/veXpmZ4STdC/4wnRfnA7BzIA286num8pCU+i2Cqz574DlXv3P
 6n5e9EzPGlbeXu3UzdE3i1cooLUFYUJ+J5J/8glCKourw97FctMjgBmX/cR6KXbRl6NW8uoDTP+
 TN29ekBLFXrnD/Vbqy2Pu7Mme2KYCgDoFBU+O7M1wWr8ME7ICLxsyioCqQzIBdQWXCma5w7i9cV
 TPatL5XnDsIFYqA6XK5c9I32sDpiX6lqrhVp7kXZmXyKiCdsQVroo0feCbyt6FFJQXY4/NV//gh
 h2hvppJ1uW77iQd30C9r39YId3Q8yBw8BKhzZp1/PRKIC8QeNstb6d+bI5FinV/VRraMp4vUGy+
 erNo6QCcncVt5GfWCFg==
X-Proofpoint-GUID: MOGMhC7wICvWioy81sOfiHIiIXuwBplO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX8XYaDbswWgp2
 ap5LdLTs/LsNw2smLB7o0Iji8WASQXxkYvSNAt02LcgybYPqKBlCGOeNpB4hIpEv8oW3d3ZoxD/
 SrPi1Riim/hY21amZ8cFrrFb47es8dg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:
>
> msm_video_register() publishes the video device node with
> video_register_device() and only afterwards assigns the driver data
> with video_set_drvdata().  As soon as video_register_device() sets
> V4L2_FL_REGISTERED, the character device is openable and
> __video_do_ioctl() lets ioctls through to the driver callbacks, but
> video_drvdata() still returns NULL until video_set_drvdata() runs.
> An ioctl(VIDIOC_ENUM_FMT) arriving in that window reaches
> video_enum_fmt(), which dereferences video_drvdata(file) unconditionally
> and reads video->type on a NULL pointer, crashing the kernel with a
> NULL pointer dereference:
>
>   BUG: KASAN: null-ptr-deref in video_enum_fmt+0x5f/0x280 [qcom_camss]
>   Read of size 4 at addr 00000000000009f0 by task v4lpoke/88
>   Call Trace:
>    video_enum_fmt+0x5f/0x280 [qcom_camss]
>    v4l_enum_fmt+0x115/0x22d0
>    __video_do_ioctl+0x317/0x650
>    video_usercopy+0x3a2/0xa00
>    v4l2_ioctl+0xd6/0xf0
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> Move video_set_drvdata() before video_register_device().  The vdev
> pointer and the video struct are already fully set up at that point,
> and video_set_drvdata() only writes dev.driver_data of the zeroed,
> not-yet-registered device, which device_initialize() does not clear.
> This matches the ordering used by other V4L2 drivers, e.g. vivid.

The commit message is overly verbose for such a simple issue, could
you please simplify. This is just a logical ordering problem, the
video ops can be invoked as soon as the video device is registered, so
drvdata must be initialized before that point.

>
> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video devi=
ce nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/platform/qcom/camss/camss-video.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> Tested on a v7.3 KASAN + LOCKDEP x86_64 test kernel (driver built via
> COMPILE_TEST, probe driven to the registration point by a stub platform
> device): with the unpatched driver, an ioctl(VIDIOC_ENUM_FMT) issued
> inside the registration window crashes the kernel 3/3 runs; with this
> patch, the same ioctl in the same window returns 0 and nothing crashes.
> The window was widened to 3 s by a kretprobe on
> __video_register_device(); it is a few instructions long in an
> unmodified kernel.  On master b83b037f934ea2bc only git am (clean) and
> checkpatch --strict (clean) were run; the touched file is byte-identical
> (blob 0852eb6f1315) on current master e844957d87c06463 and on v7.3.8.
> A reproducer package is available privately.
>
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/me=
dia/platform/qcom/camss/camss-video.c
> index 0852eb6f1315..22c03be7849c 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -739,6 +739,7 @@ int msm_video_register(struct camss_video *video, str=
uct v4l2_device *v4l2_dev,
>         vdev->queue =3D &video->vb2_q;
>         vdev->lock =3D &video->lock;
>         strscpy(vdev->name, name, sizeof(vdev->name));
> +       video_set_drvdata(vdev, video);
>
>         ret =3D video_register_device(vdev, VFL_TYPE_VIDEO, -1);
>         if (ret < 0) {
> @@ -747,7 +748,6 @@ int msm_video_register(struct camss_video *video, str=
uct v4l2_device *v4l2_dev,
>                 goto error_video_register;
>         }
>
> -       video_set_drvdata(vdev, video);
>         atomic_inc(&video->camss->ref_count);
>
>         return 0;
> --
> 2.43.0
