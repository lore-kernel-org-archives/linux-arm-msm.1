Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507442;
	b=2xVFV90rET5Z+1TcOAy3KVmzFnkz1Ss9EK1i8p7vreYVuPpVaPBN4thfOugmjzgfRx6Q
	 ZZb9GMC5BvN/owdbcgPkM3L/rvvYureTD4yf12eEdmG7uBVTqOZ9vMjhtVnJt3+pwKKMN
	 nWif5je3yyT88VCnEcvgfPUq+8mHLiF3XrtePLmx2S9GZllGJENqB74Gf77J+LBF6A79L
	 65QO+Gf0WxkMaa6C5fL0LqtCqkK6NoPxaBYhX04oUg4mbhJamuFDRwvSWlVV/Ih47Eef9
	 l+ddGoiR0DFHBJJHGMh8jtfv7nXI1tMpGO5HHHWDIQpfXuHmsCKCa2vitdgQcJjllSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
	b=CNx6746TEl1PUYyXqFBtjsdVrnlFaR9I1v1rZhjEyQ/HIk6blun3DLCtfbG/76YRpTUo
	 H19NkwzoqvqgULuVFeE/KivAAHagqWZbYX6FaELVLe/Gl6yskEbAThH0cHDArr7ytkSK5
	 rbAKIQSGj8kEv3jm4EGd3pfVw7DePi6+yFhkVy/nNVybdE46DsKRu0NkhZDroHAyV0RDn
	 qsu/65tkgcTtw/+n5aPQ1y+NBOz6gtcz/ofuBn0zENasysztkkbtmaF/TZWTn1LW7MhAd
	 chaXCzP0Y8MxvdZwuacr6dh9iCIuW1oCvb/GBg9DtuMneLJ3zt7NJkW100ZLKyEkB1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3jqNitd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCNI3Z1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABB8606A32E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABB8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3jqNitd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCNI3Z1p
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXGx3289464
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=; b=Y3jqNitdh3hk+VTr
	VjTJOZEydzPtY8l6fv75pJxL3G7+NHY6fg/NDK2ajnsWoOFwxPuNyRR6kDr7/L22
	6ZZ8fbvf49WMzNOh6JfAoL+swGZtPblPlDxKbbQ6z4xJsjeaf+lEVhcbeajfPgAX
	mqnvW9i0/srcOThWlRpueR23hRoVPjlLTeyVJ9q/qYzKPcvyuu7Z7J8PEEOpb3dJ
	gYnmdhiYz3gQRgIjgXnzZ6ho6B5kFg3Z3cGKfCzktPYGVmSMxpK8gJURX+uYBIYb
	Rcs9incW1wVp7TVgND5MPteGjHsE0jH4bChR8mhIffrj+dOewtSI7K3NK+kyqo3m
	+5VkrQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yh04q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:20 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1e7e3d078so6328715ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:37:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507440; cv=none;
        d=google.com; s=arc-20260327;
        b=lxCI5SXPSnfq83SbsRCRkXbOifS8CYel0nIkUxQVwk0vOSd1ZXMmBmfPNAduCFs2Qs
         TXXsJK/QiUAvJlm3RKlVtqbLm8E0g6a1+vewAnfzpOokTCoYr0Z9opgNto97GVWm0U88
         OZYZ845fv4Dh/WoVA/h7WZB3wC4dj8CusAzqBbcp6Wfq46ToqslZvYfP7fYIjsSTrGrU
         iNOo9URsm7pGVXxrQZyUo1JndXI3Y87tOzhA0NblbyNpp404s79mOMqAL2nYyudpe1m/
         N+25pQQVAgBp3VFRa7FOrfwG1TlnalCuDqRLRndH1jJ04MP6OnUDsOa9ejCxHol52Czw
         Rysg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        fh=Oe81aKQd/gL2wQa0zab6lP6sT07Roc0FWnScAnXwB2k=;
        b=VLqdOtmCvPozexwU/y9Jv7SI2J4hA83xLEtPE9QHMWi8fRepgA15P3J946daInr6Dd
         XTonBqDPloc3VEhth/UZVUsBv4wQjtVp3mQH1BYqSNeQG0RgWqdb2UduCWSDP8mMql85
         jsa41hBFeIxCiTrTATH/O89QayLDgiunl1hX8L2+DONuXc/iAizTJGUi9BVlZkVQgISZ
         LkkTelDHijJyWBYfIxlGn7Sdmn1aBpVehiBLl+xPWHHmw6wu//bWbkmIvXZC7LeIg8tI
         8fR4fyFbaiUaGKLgqlzf9FjBcj5IOi08Kdc20KBVHzEtEI2yTw1am+cjXOFCdrPKo0kP
         BbOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507440; x=1798112240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        b=FCNI3Z1pBRsSldfZs/XG7EO09Z/CU5sScHImTWUz2EWZpuEOxMcCBRqLjXEhOYmUux
         5ZBaD+UrjM8kiuQV0O2H9bAOAlXFaWDe5fWYd+mok7dUD91mqr5CffJbkmw/V76ykfxi
         4iozDP7cGoHxghqJCZyPmq1Pykh0Tzkf9iiPY7CzpuINmc+80/Ma3NWYLQAC6F97r7FA
         O2Do0NuAN6uDdF9KwMg+v2DG7L45JUvfs8XGfoT6LuDheM46Cn09JRJi3UGblBpvo3yw
         fK+lamJOarKh8t/eT99VtR1EN7UlZ1hFYXF1IwCuBJUCFdXX9XwgRXWFGsxmwfHB+RzV
         VxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507440; x=1798112240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        b=orIqdSmrFWKb2mAn51Z0RMJA+FNFwAi+vBwonYIaniE1vU+k7NR+GFRPvg39gPElnR
         zSIi59KP89nJk7PRIiocQ3eDppTqxqnFVLzmRSdDoXMUYujah1mKrAgPMGmLoLiBvMZh
         6+Z2cF5dVFyA07I31PV9V3PKHHbKJe8eNUcSnFECWdWvD4O6Y820cLn0s8Mz1JPZ/4R2
         AuFiluAoPuN51IdCdvYEQZ0BMiAEzjQNKhE6lBSCRx/Pi7pu/U5BsN3JMtK+5FKS4q2q
         HBb0jFjHt/bbihnhgKnrk7mfULyMwFpPnN2ZmTJg8c9umoGiJFdJEvJPyrVTjqhmMVTf
         sK9w==
X-Forwarded-Encrypted: i=1; AL+hErF94EwR06k6UjZPmbs4xOr3e+R4F0qeqZdS7O1X1T4pih2RHljYdzW36OOnNolxxuajxhSN/VWoQ6alZ+/H@vger.kernel.org
X-Gm-Message-State: AB4q+uHidUB07lxzaCgEwYJRY9ciB2AqH8CcpGJMSKQjgDPlNxzMDkLV
	1YKbwZlSoDVkDnu9rHeGx5YvToA/8FIl+OYy787q2+1UGooaKpNuqyik+DuUXLerCx1av1ru+Fo
	C3VZuNrC80Cfycs1DLvJPM/tPz1UuOACOo7HJ2YUC8Zldo3wqgV+x8iCrlZnZ6HFvn72YU18tO/
	sBY2kVgEEJmdkja0+OZZQdH6Qy3lhHjI0alQEWM3frTY8=
X-Gm-Gg: AZFdTZcTA5sRHiTadDd2+puo0OWIGZT3gqfhCf+bD6BnPUrTI+6Qg/Fbh9IJm9nsmvg
	oUpFeFuNTyQgrDOLoL5phO1WNKxeXs88m7GUidrp3+rvAD1OAcj06sh5FNpqMS74jxc8M8FcUpi
	WWs8tMUV1oZJdCwfVqNL/1TeBz4LKl7S+nkc07DhGUbTXfYEROEqqELwbBwrwohkpvJMhU
X-Received: by 2002:a17:903:41c5:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f548feb48fmr15333985ad.25.1797507439624;
        Thu, 17 Dec 2026 03:37:19 -0800 (PST)
X-Received: by 2002:a17:903:41c5:b0:2f0:3a37:c12b with SMTP id
 d9443c01a7336-2f548feb48fmr15333655ad.25.1797507439093; Thu, 17 Dec 2026
 03:37:19 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
In-Reply-To: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:07 +0100
X-Gm-Features: Aa3M54rdo39x-EK-D0evNpdOkMTEZsk6Raw93ztI1OWqQ_PTANJ4DsfMMXqEMbk
Message-ID: <CAPx+jO-ru5t+zS4f5cWkXXNXznC9m2BEUfCVGLg_zAqht=4ASQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23c970 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=V-pzKxNpYlKBWnnTWEcA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX+5MIfBFj6fuY
 caNfSoZ+yECkcZm6pXHeRbIeUbGPNPK1wXOKLaZx8xXRzyRQzwmquW4ZQmL5ZdcbCckNqwfzEHF
 HMv3KWkCpkX3Zq1GZyCNWUEYE8bUJ/8=
X-Proofpoint-ORIG-GUID: O3q_a7-ytOiVPDiXqA_hTB_MjZ0XbMJ8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX803CxThc7RcI
 l8v0fjRkkZAqGYYJYNzrzMElQsuIKcfRrg711KhTJ/mnY7ae2HW1xszjzcFPZyNVs3dQ0AA16Ih
 D2+/l4aEhhHpCHY7kBVLXL8zCVMYqDRMy3Q9MvjxXbkAV59UQKDZENebWXBW4yCw0BwWSEWAIfY
 ZdUNaydMhb/844fn8lOQzBKWlq7E4Jxrb2c+tNRtkZn3ycJdSrzcb2La/xjM5rI07T8WH/NQcJd
 RgnArGzBeXJ0t+ugz8tsyY/iToKoxqjjLKfi6Gd3TAsoBSPBQ4jlNpbktB2FLeEPvAdAt57T7g/
 pAGbeuQ0gg4q/HOtq6TcfpiT0Q4RdHeo+Bl+VdLgVva/v4tJa/vF9KOz2w97gc84OzehSTGKUWR
 TK7z1c5Qpo1gc/d56h0UMuMmBeAcpmXG95/cMadlpzgOCUIdxuIJJMh7ofgWT3azDzTzpSclmrF
 2vvAYx3adxOCDxsVTjA==
X-Proofpoint-GUID: O3q_a7-ytOiVPDiXqA_hTB_MjZ0XbMJ8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046

On Sun, Dec 13, 2026 at 3:32=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Until rpmhpd's sync_state every vote is clamped to the highest corner,
> for both the active and the sleep set, so that hardware the bootloader
> left running keeps the rail level it needs until its driver takes over.
> Nothing the bootloader leaves behind runs on the NSP rail. Its only
> consumer is the CDSP, which Linux boots itself, so the clamp protects
> nothing there. Yet once the CDSP's proxy vote touches the rail, nsp.lvl
> is pinned at its top corner until sync_state.
>
> On X1E80100 that breaks the CDSP whenever it is booted before sync_state.
> This happens either because a consumer of rpmhpd has no driver and
> sync_state never happens (e.g. CONFIG_VIDEO_QCOM_IRIS disabled, so
> aa00000.video-codec never probes), or because the CDSP is booted early
> from the initramfs. The CDSP reaches "running" and announces its glink
> channels, then stops servicing the apps side without raising a fatal or
> watchdog interrupt:
>
>   qcom_q6v5_pas 32300000.remoteproc: timeout waiting for subsystem event =
response
>   qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1=
: failed to create endpoint
>   qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1=
: probe with driver qcom,fastrpc failed with error -12
>
> The CDSP votes NSP through its own RSC, the same way the GMU votes the
> GPU rails. Commit 89625a08484d ("pmdomain: qcom: rpmhpd: don't clamp gfx
> and gmxc before sync_state") excluded those rails from the clamp for the
> same reason. Exclude nsp as well.
>
> Tested on a Lenovo Yoga Slim 7x (X1E80100) running v7.4-rc6 with
> CONFIG_VIDEO_QCOM_IRIS disabled and the CDSP firmware in the initramfs.
> Without this change the CDSP wedges on every boot and /dev/fastrpc-cdsp
> never appears.
>
> Fixes: 3a39049f88e4 ("soc: qcom: rpmhpd: Use highest corner until sync_st=
ate")
> Cc: stable@vger.kernel.org
> Reported-by: Lo=C3=AFc Minier <loic.minier@oss.qualcomm.com>
> Link: https://github.com/qualcomm/fastrpc/issues/434
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/qcom/rpmhpd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhp=
d.c
> index 3f50e7d5dd10..ab0565bd1220 100644
> --- a/drivers/pmdomain/qcom/rpmhpd.c
> +++ b/drivers/pmdomain/qcom/rpmhpd.c
> @@ -1006,7 +1006,7 @@ static int rpmhpd_aggregate_corner(struct rpmhpd *p=
d, unsigned int corner)
>         unsigned int peer_active_corner =3D 0, peer_sleep_corner =3D 0;
>         unsigned int peer_enabled_corner;
>
> -       if (pd->state_synced || pd =3D=3D &gfx || pd =3D=3D &gmxc) {
> +       if (pd->state_synced || pd =3D=3D &gfx || pd =3D=3D &gmxc || pd =
=3D=3D &nsp) {
>                 to_active_sleep(pd, corner, &this_active_corner, &this_sl=
eep_corner);
>         } else {
>                 /* Clamp to highest corner if sync_state hasn't happened =
*/
> --
> 2.47.3
>
