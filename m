Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431159;
	b=MrnNs4oH6FI50YPAu0/BP+4HczFq0nPVtxZp+yd1yn1rKE+djcYjNUcfOmFBLfkV/dMD
	 N3xwFX6dxIldMqxDX3G8fsr+Y+KAxxsrsq/MG1DywZeVkOG8GPkoLtV4NGmr5dUg787vT
	 rnsEJGeTmzZbH4eVwUkrPbJVxVg3XMOvegsHx7tWbuqI2L6hKHRmqvG8xP2S2aSWrWwxw
	 le6KfY83799uv4SAx/637ba7LlKP4zG7YwofeuGd2hRHkHWTWwiOrjauBXxXZ1P2Dqtqs
	 PYjfs5zlGXaR/YIeJlf61KAuYRE23uo1aSgdaThbUZtO4PXodxb//iGnv4ebx/3d9zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
	b=a/wCyp9G3UOR5eCu6WWdO4IjX8gNI1AKnM4y0bXyLTYnF0XMf83t1LIvU1Rou/EKJBW5
	 RHsulIG8LZPKvw+dkEmu2BfDmGCnFFLn6rJzJm4VH6YJ3p1fAx2FzT3zrizLLJlvxkDo1
	 Y/OLpDLXBeEiEKdl/rN+6hokMUGWOIIchXmjz4yGWtRiQrr4URAq5F6D1PmcGJF+DZT7N
	 R44mKxCiyt66ATzxKbX25sb0B9l0LcKIr5i4IUhxJDl1RKOMP/BH8mYtqcEK0/ZlcDg9A
	 rxu6xzp7OxwgxZJXpPTcWusgyQ/BmVqqrjYS4EV9ldUQesASS2ejkO4hRgytdLdbUjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3knWnXO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=graI8E5d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2D3606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2D3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3knWnXO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=graI8E5d
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbLu63910785
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:25:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=; b=K3knWnXOlSEfDbbI
	V75DcncPye2kECpx9UySJyTGfLTMQuDej3/GjLopggcFtW+MGCAo5xRxNpkYC3FJ
	BoDQ/ieRU6zLGyMTH4FMZzOi+z3AKA+9T8cI6n+Mqewlj5WU5KmLjzpgLTumRyRH
	073wa68DTj34VD2PB3IYxZ8v0pqD44sbGeindrUyIZhY2Bzaajshuu2DLQmV18xC
	gm0IfmzpNu2E7RANuRjkR8ZNkrU0LU5vK2GtKXzz4mMPObMBNd+dxoTzxn98VWGr
	s5+QPBUBFcB19vs11fXAdazhJy6umGIl8IMmGqpEPWlm7JbJZqlqbx1Fs8PEoELR
	6Yxsig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh34qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:25:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so350470785a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:25:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431157; cv=none;
        d=google.com; s=arc-20260327;
        b=Rx1RaLxUZlQB3My1tXExAvJVhanSNH0M6Hix3RL+toBh0T4zF4HiTEOfXyuzEKcVL5
         5P6MLrogPSTitLpGxiVuVm2km1V8bFeGXgZiwa9CX22VTW2ALXsJAI3ZNe0E8IcED7wQ
         3izBEwxcj6PN6LPiC7gPEmYoyWZDdN5FwMVWwaMTUW2kDt5AlfNOaC8OWQG1BeX0pHEv
         cFYMBfC04ydFuQkbpW9HyqfTPqSOm7clgBOC4EzjJuSQYsuVb9VdmLfDG8m4Rl8OM28K
         fJOzRsZu8Cmfix35pRuf5JosaAOI7Z8uTTjFaUex1FuUBOD+yzVJw5oFRW2cQ5mVNT6j
         1udQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
        fh=LviO7ULWWcQftfmrm7bLQnfiknWoY/xwoDsgZokq5S4=;
        b=MmlKLBXgJ8SN8f9yFvX7Y02L//OzvnorMPfjhssyQi2If85OtmEZ1kFE2Srvom/ovz
         LO9GQ34KiqEnTz50LfEKfGztI5gusBZN9qx5XIme0Pt6/OjEpG6UQ5rVUtmkwQ4W3T7v
         O7t4kTggZM+4NLZZMfmKTSQwHRKZgXh34VNJ4H3YI4JcsYrnOKLOglRfQ1UPADNPwFId
         6P23v2HyjuybDqj8YQNnUJmxPZI3yjgHErCJc8UHTeScnedJeLddYcV4+BRI87RloTOP
         GJ+RtVO/iL5dSk9J478C3mkOhMbk6Q0Vhxaif5C7IU/3XNe8jdoupX6NCWU4ochk7GG/
         qoHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431157; x=1798035957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
        b=graI8E5d7S9uZ5OfaztTfZi1/AYp8Pb1XfTKhLugbkfTZ1CBNBoHGgWXzaBc1glJ8v
         wIeVBHSK2N3HQS2hoyzCqk4dOuTSZuAVqcbKF7ZjxPcRmdcs0ckO0T8c9H+rrCxVS12T
         FxoSeUxRGAhZ9BZ9lvERkwJaH7FMUXYQwBhGNAV1Ixvobhgmi2ShGxtboY2qmkazq96k
         4e+OIultOVR9tXKCdz1kxUUGs9/c6pmTKAM5f4GDh8+V4sRuwJN4dBZS1dcEb77RSkOE
         tQe5/Q1D7F1Q0TJRGZ1vK9qG5qMKPhCqbv/+FX3GahrTwh01hGGSiYh3w1oCXgjJqynE
         QVRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431157; x=1798035957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
        b=DQ3nZqZ3TuQRbQLw9TeFZy1vnnOiiLuDd/pjGhgLlFZqbAxxuT0Af2sl/BCpXIkgmQ
         uI61Ic2RBtzFxByP9QTQrFINWdEtJPkLA9/tucEjtYJaDr7ewFWqfGfAJlp9cjJDfLio
         BaXJ0691D6l1bxHcURsE6t7PiVPseBxtcQHbUjT21zrSiViwMGJGJWI2ojezJ6emo1dQ
         SBzA7iXEUoRh112Dn9uLQAmb69Sj2XfEaPfds1adCxb4Vk/v72hGh3cBd1pHGm19AMpg
         xhLsBZh80LYaVXj9yiPCVG+Zk9fXOVlSNikwo4uWvsbwD02hYIzSCXZT4OGYCrCrW3Lh
         4SKw==
X-Forwarded-Encrypted: i=1; AL+hErEr3P7SqPWUd6ZEEgVdUrB2RhAtkGN/ati15uE6qqC9k3ypQ8rnQziGabh4Eg/YLFQJtktlQOaks2V5FCub@vger.kernel.org
X-Gm-Message-State: AB4q+uFmBGxG4uUQHYRFMw8enu7NpFxyPgewBoH6FHg33AEAwNizCfNB
	AyC9lctf1i3F51tYJBHKl1I0r/hrtoEnEjX6WGxfA/VoR8rqHuwyF+ZVg2zENHgJ8fNczSV4JIK
	oB088cdW6tNMqJ47oGe4lc+0AzWQpNcq4Lz9/nIrbz/vfO2S2H18BD5th5xdihyTu2WOIQsblmX
	k/7uOvT1sJIcg0VCbL+E61KKVgnaiTAAN5DzDOsPitjao=
X-Gm-Gg: AZFdTZeZKLhUu3AvMuh2FQFIjvEdG45CkZlDs8+4xfxgcEP1Vb/ly1Ke4lmVYKbRraR
	QF9OP3Sj73/W/AuoTS8vwARIE9P2xKLY7XIUaVnmzJEXB5rkCt4VvHUWO+LEfKUvkEi0psXdY7y
	Cao0AEFvoW8wyFDu11UiHhmYvSeviaKlT5AYXkgKjzn1FG6vt/PrDbXYoxf2EUFO0qF2FrgjJwX
	wxJT8YqD/SU2oRYnB7R5ivSYw4+7zPtpkUWkx23JuVzelj0Tni0A66unpd4RRsX7JhHBbVeciIp
	dTkW1T+X+4nKMjogvcnFoDIaUOdJBhZUi2MgW4s=
X-Received: by 2002:a05:620a:8c8a:b0:949:7781:6a31 with SMTP id af79cd13be357-94d49b0e7fbmr334930585a.76.1797431156694;
        Wed, 16 Dec 2026 06:25:56 -0800 (PST)
X-Received: by 2002:a05:620a:8c8a:b0:949:7781:6a31 with SMTP id
 af79cd13be357-94d49b0e7fbmr334926985a.76.1797431156250; Wed, 16 Dec 2026
 06:25:56 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797411130.git.zwq2226404116@163.com> <c012e36daebdff47e0b5affeaa76172c05682e2d.1797411130.git.zwq2226404116@163.com>
In-Reply-To: <c012e36daebdff47e0b5affeaa76172c05682e2d.1797411130.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:25:44 +0100
X-Gm-Features: Aa3M54oWTIn5eMLFZk4UhOTjzDF35o0cXVjkekTA7itLx5mMIAg8NSA4WHtMikI
Message-ID: <CAFEp6-1pta2wqCGkDfTRGCcs7tQRm2pCpZyCJ-_K-P1GCmkj4w@mail.gmail.com>
Subject: Re: [PATCH v10 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
To: Wanquan Zhong <zwq2226404116@163.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: cWtP7er2l9gmACktD-sTtc0OZTKoWr7N
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229f75 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=Byx-y9mGAAAA:8 a=5FWdBngzKD2SJBRUJUoA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: cWtP7er2l9gmACktD-sTtc0OZTKoWr7N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX2SY1TYfK1pNK
 BgPcTUUZjE71KMbKbNXAIukFloHDO6xNi5wY9jUxLxzG5rH3/giKOP7G9prHRjwXJSxRv4BFSrd
 +eUuZD3qPrE4M9obEZwNVZ1iVAUcEAE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX2IrRp1EHeDDz
 m04ANtreEwTW2qlLTladnb3DljFLi0m64Z1E01FBqVQKpreVTrqBwt5+PR0tjJlAu14HZ1DLvcn
 xyg92btcF0620y+QKNaOxehvNUbl+KCzOqMxpcCPUj9Xg5kq4sDTenRTcvqwFMqria0XN9J9b7+
 8D4DeTwEvVo2oHA1iV7gGPEP/c14692XvW0qsjuGvrwljmw5YrqUBJmSrLjWlHkFY09mCnw1A1b
 EBeMMLcSGu1kukVCREfQlvP+T35J9c8lGLiXkMUJk+QQ1+meb2nIWrPJ7wYg82c4VpIzGUhjPBt
 O3EHIUucdq2JNKD9stpoNpOq/poMizAsRN1OLeDwOqaJektpZNcG39yiFytHlvTQjAV9i380INr
 q7bppXjqUY0uLi/A1aeQaBDrCtt1ZNLKJo+YDshs/pHONmX/C67zDL9FxIZUnVj7Z1WtOsF00Ms
 DawX/15K26YY9yJzHjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On Wed, Dec 16, 2026 at 9:56=E2=80=AFAM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
> ADB port through the wwan subsystem.
>
> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---
> Unchanged from v7 2/2 (Reviewed-by: Loic Poulain).

Again, please carry the already given tags properly...

>
>  drivers/net/wwan/mhi_wwan_ctrl.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan=
_ctrl.c
> index a31d8540fbb8..50a3a940357b 100644
> --- a/drivers/net/wwan/mhi_wwan_ctrl.c
> +++ b/drivers/net/wwan/mhi_wwan_ctrl.c
> @@ -263,6 +263,7 @@ static const struct mhi_device_id mhi_wwan_ctrl_match=
_table[] =3D {
>         { .chan =3D "DIAG", .driver_data =3D WWAN_PORT_QCDM },
>         { .chan =3D "FIREHOSE", .driver_data =3D WWAN_PORT_FIREHOSE },
>         { .chan =3D "NMEA", .driver_data =3D WWAN_PORT_NMEA },
> +       { .chan =3D "ADB", .driver_data =3D WWAN_PORT_ADB },
>         {},
>  };
>  MODULE_DEVICE_TABLE(mhi, mhi_wwan_ctrl_match_table);
> --
> 2.53.0
>
