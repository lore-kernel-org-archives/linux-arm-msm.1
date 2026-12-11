Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985362;
	b=O0qritFCVhEJdaZfQhRrUAY6EqPlimI4NzaGhjgQZGD64L7CTMSXp6+sPbGvY29wOU1h
	 7D6T7P978RaFOpAwIDd20+4MIpraWm46delBJeAks8x0P7YllbQ0w0YwWhlTc9tOo0ScO
	 7Uwd5OUwsjZ7cI3EC3KOxqTbTZEPccDVEYLqcyHbZISR69Qu0SvWHWYuvski6N24dr0Ty
	 zwctdxEs/y/tKeEqjCRePNnyXRYtOPy+tUXUJEy3QQY6qHN3TX5jCNdndMUKs+UMzHRYW
	 EKjmDRguz/pOMDrZ256rEkK7D1LuRrhmCct89eTITdPUOpr6SFF5/bD/kT2TTXIG/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fnOxLyMvQXajhLL+ngS8H1x8fCkI3PWHMtmDfP+mY4g=;
	b=Kg+oqmokbWncF8oiklCGDxSLE7jDHnsN53iphFbAEO1kftpv6jjUibwAt7qG+GE2tOCF
	 XJZI9JYoyhJU6ImNWG4nkS56VBQtw4MOwqOHa29dfuBu5DdIMvFCY3cSBBjXFEpfCAUgs
	 XKLIMfYxAzSWRhpsqw4XnkMdT+iPSxJh8MDOW2yPXm97961UZVqvABrCmGqwwx1kY1tMi
	 btS2fWunXqA/WKNXuQcSkLmPJBfqbrWi7xkp5g5x4VGF26udGLgfmt8nCwECAZfxrmpEe
	 3ztPtE+MIMq8WLWVmPvar3Scjts0YQCCNHT4Udv0Xb6xMZ/rOidHl7mEGXftAgAPlSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o8qLdSQd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anuvDQAz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7EA606A689
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7EA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o8qLdSQd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anuvDQAz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pH2I3882516
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fnOxLyMvQXajhLL+ngS8H1x8fCkI3PWHMtmDfP+mY4g=; b=o8qLdSQdV19z6YCV
	zpUg22taLY2MCQysPLSMarqGRCfqJWRByBdVTcq+17dYBoNudzUI5ZA1UWeVMS4D
	F4VNEDWli/dNAGkMV9/hRkkL+DOqw5Mmps1CD/eFcOM/TwaOZJU2KJlMNzNX5JkI
	Qn0OAnRkLSUErxe0yN5LFS9kFwuJrALAzRHyfCH8rvaKq42KtJ1ZiUt0CHo/LJxM
	pvUsFq3BEL80zcymtM6WR82f9FT7RjLJpsMUGYCBwobQcgCMKcwV+ZM3FQEbpP6r
	q4b3B2NJoLj24uBd19UdSvWDYCtr0LSGb8Wow/tqibNtcFIzgZYtvN1fpQG/xqZb
	4cmlLA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0xe9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:36:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so976361a91.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985360; x=1797590160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnOxLyMvQXajhLL+ngS8H1x8fCkI3PWHMtmDfP+mY4g=;
        b=anuvDQAzCYjjyPViM7PXiZv2rVrk7q5164LbxKt+2SbLYFk55DBtePd2qlz9OS9gNX
         AKGqgGnEnogiP5l0UN3HYT/JDahEEGOLmT+2kxxujHDhiqtdULobBAR3SKw2WACGEp71
         5WDi6Mix9FSnLFLONm4egd7yGzeZGUSmqweF3xgcAJxpXeEQYf4mwzvs0oKrWiTHA3Nw
         g3e2duxDHPJ9zyTycHL1AZB72k6hq9q6wyhMo9eJ8UjnexXQzZYk30/pfXDc/SsGndMo
         XMDbmaIp8+LdratfymTHpikB4UMjA2Y9apEB8nMS+R8WfRrwg3axysaYR14QMLIvrl7Y
         P7iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985360; x=1797590160;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnOxLyMvQXajhLL+ngS8H1x8fCkI3PWHMtmDfP+mY4g=;
        b=kQ58vrjzFzn7FFh1Jc70wx9I/LnjpXCcXh9XHU4ImzY8IqqWtaHJgYObGz5TMk4HRw
         dro0M1U/PF4YomGYhVymC9NjkbOXd+WlK24aKi+JwU0NXed0qa6Fam0e5ggg2bEhIaQr
         fcv2UAGIcEs8Sw9uP6tir51TiuFPDKbigwAFZaBfNpTuolc9MyKg6pl9ZIJQcYywhpZI
         FaTtmGKz0NMf+ogUssmM11jgtH0rn1R4UtL7bWvyqzi+MaIWAZNVsA1qaN2FrXgrQ8YU
         lTgpHaY+eg5ftgx4Q4qeuILiyfDBn2G2tjdwCMybuJmOcPCWWEfotqPJcktig3hrX2Sq
         o1JQ==
X-Forwarded-Encrypted: i=1; AL+hErH7fYOAJHQC14T72eyn63kgQrmKqAG6p3KdRt0xT8hiRUZMPi8b4f+sDxtF9ZhP01Iy9Wk5ayaCBwvUsgGS@vger.kernel.org
X-Gm-Message-State: AB4q+uGYKPkqW1e5Grr4faseH74u8BqjUYWu6WhJy7DqL7lpYEoZuby7
	eQERci/9VVarUY64AC/zrX6frIPx/98D9Qp+4fPneIoL8QTt52Yk2OIY6MJo2QLmuaos28yQXyI
	ILZW2MNUkCnSCOb1Hm1uBTLz23vIZpQn7sNUv8Og6ODlfDvU5Q7Widni0u++oC21D9hn7
X-Gm-Gg: AZFdTZeH1WLMqsjQBTg1UJN5ArwAcDA4PuqHy1wppgRWNiNgqsfyMv6FlOg15187Fdu
	wrOjNeF5kMXV437dlqcOlUwEXaQTx0VDj5pMBI5G20Gm3S3YM3yOzBW0VtF3oI99etfcVZaW/V8
	2PjvUrrCRwRYQherCoL6Xv5HSN06QViZ/deNlvG9ZZYFKpeheWnfcl0qfBtKP7O/tJt2yW74VRs
	Zp6Y/Kw58zv8QV1uoujipldtMFZnDFiR+Tc440V/LwRv2mHH1mqoZqx3GjKiT4c7GyYhAbI81Q8
	qIfWfajaYM9tDnt1X5XSnBeLwYEcgZpZ2OTM9lYxRFXqCBy+6iDHHVYvPGbCNG3rSY3qc5BryTV
	ZHA+KdNSi4qYwfEZTAEP2WLVI1D8uc8SG2OHFcVT0z1qTRW1IESvkfk18oBoXSATyCEfW4EF7Ye
	aktMXVGQQ=
X-Received: by 2002:a17:90b:5348:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b8ba1c5b25mr1902532a91.1.1796985359655;
        Fri, 11 Dec 2026 02:35:59 -0800 (PST)
X-Received: by 2002:a17:90b:5348:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b8ba1c5b25mr1902496a91.1.1796985359125;
        Fri, 11 Dec 2026 02:35:59 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee535bc1sm1466076b3a.3.2026.12.11.02.35.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:35:58 -0800 (PST)
Message-ID: <8acb1731-4ab5-4a4d-a275-ba0099eb917c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:05:52 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
 <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ZPYDWxt1Ebvv34bDMlIAny7vs9D_c5CX
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bd211 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=CsBGyMJPVU6AzPlr6FQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXz07H9S5apGig
 pa42Qpvyxlf5LVcjjj/mn0OhoGyykv4hr8oTQcPcmWyQTlG7/nAdVXtF+QCPdLrKHoNwXFkDeYc
 YLtCrjbcBM0XDtRX/uSTVLX9lMI0hxCv+nxhXz5d0s0nh7t8Gj+z8E6BIDwsc0dBpQqnDsSjTkV
 i/qg5upcp0cRIybmfRSzcdi9BJmeO54j0fQrhybqoT/r+LDfBwWWbHm1FSlowXMnDakDZQez41S
 OVHp73gL0OyjI7O9DQLnBG/C46FOgw+JLuHtUV9nJ6abcaO2yziMvIAw1u+EQfLCnGFXa+6A4OG
 8vWI8FyLTEYKNJecuq4nXrkjGo3VpvbDcKl0fw7DodwZxXUZOuBnas26bH21Ep0lRgiKB4+NTfH
 FrbXn1/d8lEBg39lCLq4LyCwR388VHbiQZHJZQR/ZkF1neHOot/A4hagMES5iet9tPBf/2uFMZr
 JzjAq5V5ktrrGZMgo9g==
X-Proofpoint-ORIG-GUID: ZPYDWxt1Ebvv34bDMlIAny7vs9D_c5CX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXy9yTm46kcVWc
 VsLHPOtjdqE3XK9VA9bqxcG0+YjLt2S1V9V0Ry57PqIO0+N5rit2kDWE9joxeKEtYlaXg3gaafM
 thdmlcBO3BDBgBQcvrdGBxhVZdIw1tg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110042


On 04-12-2026 12:52 am, Loic Poulain wrote:
> Hi Vishnu,
>
> On Thu, Dec 3, 2026 at 5:11 PM Vishnu Santhosh
> <vishnu.santhosh@oss.qualcomm.com> wrote:
>> Newer modem firmware can use QMAP to carry several data connections over
>> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
>> BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
>> bit 1 is set in the signal byte of the OPEN command it receives. The
>> driver always sends 0, so QMAP stays disabled.
>>
>> The modem sets the same bit in its own OPEN command if it supports QMAP.
>> Remember the bit for each channel and set it in the OPEN command sent to
>> the modem. The modem always opens a channel before its network interface
>> is created, so the bit is known by the time ndo_open() sends the OPEN
>> command. Firmware that does not set the bit is not affected.
> How the user side knows it has to use QMAP/RMNET vs using the
> interface as raw IP.

Checked with our ModemManager team on how this is handled in userspace:
ModemManager selects between QMAP and Raw-IP based on the multiplex
property in MMSimpleConnectProperties [1] (for example,
mmcli -m any --simple-connect="apn=<apn>,multiplex=required", or via the
driver default in ModemManager).

When multiplexing is enabled, ModemManager configures QMAP on the modem
via QMI WDA / DPM and creates rmnet interfaces on top of wwanX;
otherwise it uses wwanX directly as Raw-IP. Echoing the signal bit in
the BAM-DMUX OPEN command is a prerequisite for the modem to use QMAP,
but does not switch the channel away from Raw-IP on its own.

[1] https://www.freedesktop.org/software/ModemManager/doc/latest/libmm-glib/MMSimpleConnectProperties.html

Thanks,
Vishnu

>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>>   drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>>   1 file changed, 11 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8d6a8bb52dd9fe89 100644
>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
>> @@ -32,6 +32,9 @@
>>   #define BAM_DMUX_HDR_MAGIC             0x33fc
>>   #define BAM_DMUX_LEN_FROM_DMA          0xffff
>>
>> +/* Signal bits in OPEN commands */
>> +#define BAM_DMUX_OPEN_QMAP             BIT(1)
> It would be good to make the name reflect the field this bit belongs to.
> Perhaps BAM_DMUX_OPEN_SIG_QMAP

Agreed on including SIG in the name. As Stephan pointed out on this
patch, bit 1 of the signal field is the dynamic MTU bit
(DYNAMIC_MTU_MASK downstream), which the modem requires in OPEN before
using QMAP and 0xffff-length packets. I will rename the macro to
BAM_DMUX_SIG_DYNAMIC_MTU in v2, so the name stays valid if full dynamic
MTU support is added in the future. Does that look fine to you?

Thanks,
Vishnu

>
>> +
>>   #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
>>   #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000)
>>
>> @@ -90,6 +93,7 @@ struct bam_dmux {
>>          struct work_struct tx_wakeup_work;
>>
>>          DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
>> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
>>          struct work_struct register_netdev_work;
>>          struct net_device *netdevs[BAM_DMUX_NUM_CH];
>>   };
>> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *bndev, u8 cmd)
>>          hdr->magic = BAM_DMUX_HDR_MAGIC;
>>          hdr->cmd = cmd;
>>          hdr->ch = bndev->ch;
>> +       if (cmd == BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->remote_qmap))
>> +               hdr->signal = BAM_DMUX_OPEN_QMAP;
>>
>>          skb_dma = bam_dmux_tx_queue(dmux, skb);
>>          if (!skb_dma) {
>> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
>>   {
>>          struct net_device *netdev = dmux->netdevs[hdr->ch];
>>
>> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
>> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
>> +               hdr->signal);
>>
>>          if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>>                  dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch);
>>                  return;
>>          }
>>
>> +       /* Use QMAP on our side of the channel only if the remote supports it */
>> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPEN_QMAP);
>> +
>>          if (netdev) {
>>                  netif_device_attach(netdev);
>>          } else {
>>
>> --
>> 2.34.1
>>
