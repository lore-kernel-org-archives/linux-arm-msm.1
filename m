Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325754;
	b=vQt3cZaiGlRLp4EZ8V8ZpMbP1pWf4KTUpNX7Uqd8csGXBBH/ldi3FBVjKSAR76wHODPa
	 zbN7dLGB4VdSPli4AU67k/klYapxgNVQW5UooqwWUF/kl3dEE6/2/mcD4qGm3E5VPUdga
	 gxoCohi8UdJFFjvjN++dkeNzLbeoaej9ZE2YThclmYKfxGFOxk9mLs50zZuvpv/UwuDJ/
	 /X0u4se5CUS8Cbbfmk7vCfBkTukreW3WInFAEwMB+xtTxN7NCifQ0AzSBF1VDo62i15jS
	 DrB8+DFCAySfCBqlGFsvjocjS9ManFm/Oy9EiJEc8F3h4rsGirKkKNk0HgqrtHKdZyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
	b=O8Lq+lT5gbOwWTx5OBjl9Ltq0poXiLIOZCSR11W0blcBDTNzHQfTqGhm7i9bl6ZI2X+z
	 8LyMfwJzaXXg6CthOTKP39MeEwslk7Wqajj2rF/lUwoiIL9mYQZhHNx+OzARx4GcKp2FS
	 Y5Xt2fAtrVCvz02K2s/l9ESUfYtKYPZph/RHhY7I325XVz9WVabbG8AkX+BLvc9FO2lzY
	 mawL8mDUgowVrlM8yx0nHfR+VnSneAwBbFsnfjfQ45y9gYBoL6ETVlLxAVWFg+SJbceDy
	 hFiwGR+67Xe+HyW2WjrrAS4YWR1W6Ms7tNAL6P1ASZQoxvfJgf0k6jcExCCJDKmRrTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8oCEE0k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7ERDkI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D75606A338
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 19:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D75606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8oCEE0k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7ERDkI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3IL6Kr893379
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 19:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=; b=i8oCEE0ktCwlmEy1
	GpOr16BDv9Z7p8czV3JNUmoP7UnA85yHmLILQOhyNhTMhFGqxzbvsXhuJsyWrJEL
	Bv7+CRN5oWKWBufUTAe6UHzw939iRSiEWzPJHRvcl0GQkvdLoO3hsI9zQbSc17EP
	g5y2bKUg2V/i2rcyHOcrcpbT3UASnojySeerUr/WpNdNeAb7AU/r2jgQ3ON8cR3c
	1t+/N00e70qmlQPZ+voU2Q/grdsVVVzSHgj69Z942awS4cOED83eHxQ3zE4Vzt9n
	qAehwLtz0Iw6FXHWse+jQcwvJhGjsF2FNNoi1td1tR3VYPH4nK9l1nA4gBwfQkfU
	DSVDgg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395kc02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 19:22:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495af07676so11094185a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 11:22:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325747; cv=none;
        d=google.com; s=arc-20260327;
        b=RN6Mnu3kav+VYxGabWMBbvR/4rIZcXaX+VOCWmfaqf/DLaFgmw1bsAdMY/XHCkW1d6
         uKkJJKSF4tCYX88sORFnu3eLnsIpEq5jzhs1bb3HOn2ehfCj/4bhNhFYxaym/L/yXXQC
         krLtWVF/MJgc2XApwm82wVyGRLT/2NAoxNcHkFoAUjB3iA+NmRZcGrUlxXuBzZFkANMU
         Jid4uIXC08qdv3oyjH7wUhPfeLob7e/lChGHMjQCGHsdF1kL2UDXCmLkVywz3s5DXnWR
         1DiifS4w8dKEfKuCMDs+5GA2HID/oCJKjPIkSW6xeKTg3AnIkyNC8s9yjCFAHX2X0gKf
         jEAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        fh=58zm8NvtJztsJxIKk3tmTDboRP1pfoYuHI+2du+/VYs=;
        b=oPUe843x/lXK0rsKNtMYap8CN26/CttP/c10byxdNX4uql9TzfjGpdfGxOkuy30DW1
         TuL9qeAGjc8lwoXsVZaovk6/LbwvmVkLKEntXgtBf0uxVoFfVglaQRltetFX+LTPtpfG
         mrP2gQcspfYlrVBjDRPvpUbsUjrv3DEfQONGkuoCr/CtHT6SQ52JH1HH0GDyobVc5RKG
         GOYwc48u7iBkTeRDNp+HqNBe4sne7oVzt6rhnQkkcPf5xfqmYgZ6pjQhBLJFsyt9S5wy
         iPIUONbgOMUtbq/xSfiQfcQ4Hx+21G26OVMb5XB5dnqGib5KPjVdiydm1qq9IFyzhcxM
         zbEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796325747; x=1796930547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        b=VA7ERDkIddmAWa1IP8CNiYuQfwnW5u24G0aFSsdCoF4JDZ0J7Nml9y+KAy+Kwx5cgU
         /WwOF45JvbiNtPA6cFPLvPyq6nL/wg4GWMCgUJkjGn0hovDyJTRauhoPnl6j8+JFTq+2
         QNNbIV30e7XFZQrgIvP5tmgmSzevroP8gFuF6DIj1HULfACG5GlshaJtcF7UTp+VgwuN
         ZpJErajZHWZaXiGJVIgz9Oh+0v2Ah7J3/sAMztjX+koBo9Ip+ROHBckLKzHAsDbolXVh
         54Be4NT1HTkUYKixgez4ixpTuQbonSEBsQTA6kD4I5PSVrCp83DBviFAq2rOsVHxcxr8
         Wlmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325747; x=1796930547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        b=iE33eItQpBzBfcdie1EkFsJAxd4CNv+Wz9LFGCSgmG9PQipsoJ/l7wxHNKhoPdsLX9
         thVO5VLI+YIAbXNQV9rVIizKZIaJm91Nwga941MwyTnSJn+maEr4AnrU/nN1pb8H4KhE
         DMOKBJjXadwZfpYWMdzIHExGIDnzFznHtKW2eyoqwyQnb299gTMy5pbODXogdIvbgs86
         jhWNWxKb2F2lRR5zDHfBikoGX878gMc1Z5m0zJEuBACFFX2vfru12VO+7eTazrtQdsBc
         bca7ZW0n3PmuJ+W5apaBD+d8vDTjTqr57VOvwQcEsAkLJlIhax6KI4NRQctp45Soo/J4
         0JYQ==
X-Forwarded-Encrypted: i=1; AL+hErEW7cXgSKUABfAWRy50v0//Qu/PDNwnCyab0a6R/SPKzYRJ4TQCBCYnqzLl9ltvoM9jrXXqjC7N3oZRMgx3@vger.kernel.org
X-Gm-Message-State: APuU4Z+k5tWL+AzE+aeFCp9+jp2jXFAkxHN+iO20Uzyu3+36dfYd9V5c
	6EydClP4ygFs5GLUzIMQBZK0lL7l5YxsXyJJiluG6nYWZswWXipanMTDJYBhiHsnYpCKRgEFyrN
	R++J/t0pnUfS9QiVUsmYpC5EfiLfSs+a15Zp4eWt8xdkF5a/DoZVAb9f5aOSvgOKSGCew9KAJCj
	qX9iEDYMz0GwLiBGiae+kIrxs660R8rAUfQdOqKiamd3Y=
X-Gm-Gg: AZFdTZeVHdTxU6d5g22saHP0QPjoSgLXOhzDGoWDWsSKN5TP51n5W3eYUx+1bj1MXrM
	+VGe6IAvWqN1KfYOU2JIlJS7gflHU5Ui5qlJQP4oBzUzPtAYsBOOFoRTWIwa6VmIPDN2n8dIaHV
	OqE12ZDRdt3sJnUmsEZC4t3ZS08GlzB1pug9U8CODYhsQqnqsGQRpgu3rAcgosTseZ/GBKCU7rc
	zD2u0OzTqsCfa/o0SnHH+9JOTx3zxmnTmO1m6+6AwoVSW63XyPFO6kTTcRq1ha0TeRhoZ7Btmjg
	4g1dvBpBd4PdAxo5IVKTBMBx9dI=
X-Received: by 2002:a05:620a:2681:b0:949:752d:31e2 with SMTP id af79cd13be357-949bab3e8d1mr7568967585a.82.1796325747401;
        Thu, 03 Dec 2026 11:22:27 -0800 (PST)
X-Received: by 2002:a05:620a:2681:b0:949:752d:31e2 with SMTP id
 af79cd13be357-949bab3e8d1mr7568962385a.82.1796325746876; Thu, 03 Dec 2026
 11:22:26 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com> <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
In-Reply-To: <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 20:22:16 +0100
X-Gm-Features: Aa3M54oHn4-dI0UJZQpy_4HYehtCOkregAPKbd_bg-rDZAAr6ezKN2kG1mzS30g
Message-ID: <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11c174 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=StVHgFPQ5YFMKzf-z-8A:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfX5NCGjn2zFgpa
 lRUsNhMSzV1btZiSX8t4sBSr7JyvUrlhNCLYBz2on8tJ8xbE4QjdGiIlDWeWvboU3GHIn8B53Af
 LtOdhCXS8c6hzR3MG9OHzr7CjB4UwROOYvmAw+xJCBxVX2o++qEx3oNVa/Y1yE7LFq4+f3hJa6V
 bOQN3yjiif5egv9Mp15GclSwkZI5i1FowCo5LMuUgAv9baS+a4PtEua5eImC6Jkn72Vx9WLJ7JB
 yHrGXJh7ADYC4+RasvMAGBiVmyuqeA4pw8/0Q/IImrplXIpk9NRsRTNI3eG+sVUZeXp57u00+uU
 kH0pGIUa8lpljJDLSusIVUSIUuTeBXk5m3c/A9DY4hhIbS+i8NhChQWlEmvLjpqH94Pdg/4BdvC
 qmF655XajkQyeOUuOu9fRU6Q5TpklVcefkQt+jP1BLjqYW/KjjK1JKPNw9xRpyRgK07VqDk0Gwq
 6FWaaRDtG3ru2lcrDjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfXzq6FD22/fw+E
 53ceMHsdcZ8yemK4/vHNQ7/i2fmscXHvAJAu/nq50HBKK8LoAvJkKzZoBrgKYoHHaZAf4jVrKgq
 iExIoz8/s8wye2sIU0MMifSYOyvL41M=
X-Proofpoint-ORIG-GUID: WZIakhIdqdlXBHSRFl_A9pPlIEk8Qr6Q
X-Proofpoint-GUID: WZIakhIdqdlXBHSRFl_A9pPlIEk8Qr6Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030077

Hi Vishnu,

On Thu, Dec 3, 2026 at 5:11=E2=80=AFPM Vishnu Santhosh
<vishnu.santhosh@oss.qualcomm.com> wrote:
>
> Newer modem firmware can use QMAP to carry several data connections over
> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
> BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
> bit 1 is set in the signal byte of the OPEN command it receives. The
> driver always sends 0, so QMAP stays disabled.
>
> The modem sets the same bit in its own OPEN command if it supports QMAP.
> Remember the bit for each channel and set it in the OPEN command sent to
> the modem. The modem always opens a channel before its network interface
> is created, so the bit is known by the time ndo_open() sends the OPEN
> command. Firmware that does not set the bit is not affected.

How the user side knows it has to use QMAP/RMNET vs using the
interface as raw IP.

>
> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
> ---
>  drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam=
_dmux.c
> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8=
d6a8bb52dd9fe89 100644
> --- a/drivers/net/wwan/qcom_bam_dmux.c
> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> @@ -32,6 +32,9 @@
>  #define BAM_DMUX_HDR_MAGIC             0x33fc
>  #define BAM_DMUX_LEN_FROM_DMA          0xffff
>
> +/* Signal bits in OPEN commands */
> +#define BAM_DMUX_OPEN_QMAP             BIT(1)

It would be good to make the name reflect the field this bit belongs to.
Perhaps BAM_DMUX_OPEN_SIG_QMAP

> +
>  #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
>  #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000)
>
> @@ -90,6 +93,7 @@ struct bam_dmux {
>         struct work_struct tx_wakeup_work;
>
>         DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
>         struct work_struct register_netdev_work;
>         struct net_device *netdevs[BAM_DMUX_NUM_CH];
>  };
> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *=
bndev, u8 cmd)
>         hdr->magic =3D BAM_DMUX_HDR_MAGIC;
>         hdr->cmd =3D cmd;
>         hdr->ch =3D bndev->ch;
> +       if (cmd =3D=3D BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->rem=
ote_qmap))
> +               hdr->signal =3D BAM_DMUX_OPEN_QMAP;
>
>         skb_dma =3D bam_dmux_tx_queue(dmux, skb);
>         if (!skb_dma) {
> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux=
, struct bam_dmux_hdr *hdr)
>  {
>         struct net_device *netdev =3D dmux->netdevs[hdr->ch];
>
> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
> +               hdr->signal);
>
>         if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>                 dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch=
);
>                 return;
>         }
>
> +       /* Use QMAP on our side of the channel only if the remote support=
s it */
> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPE=
N_QMAP);
> +
>         if (netdev) {
>                 netif_device_attach(netdev);
>         } else {
>
> --
> 2.34.1
>
