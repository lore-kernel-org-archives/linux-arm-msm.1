Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987296;
	b=eQUjsY7dWjbRVsrGGI/Jb5Ts0YkAgWu6g7cQNCpqkaCyOz3aHK2/pxHvuzH11ep6Qpap
	 ys79glYMw6Wh7/Hr8urIty3ef4Pcr4KliwmtOr/651nCCe8SDXGyT/5rF+LZEdN8ke8t6
	 w6BJT28IDbqKZkD043rkCBF6VrGybHaqxPm4tisC9Tf8+rBR5KPdLBDPx6Cbq/G3g1Sv+
	 YIgL71F/BCgCJXTpsac4quPN8yJ/wY6dGYgwg/0tJqcYlpMwvPTLkeYNlsN8Eohgf5Zub
	 5KlHvk7pxhB2N+7kZS93Wo0vvKETdFa0m1PVkGbRCz8ryW6gSV8r0seBbqSlVqYgVJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=;
	b=2OMgvOY0h7TibGnp1+51OSam5HZk5H5VpdBs7eN0LZm5VM4hTCttX6L3ByQuErN63kzl
	 w71d95kxnuFBtOc0mHGcnTUbfFXx9vDrzziPUgekqbUOLF5TwSx+7pHJN3zvRkQ5NVIRe
	 wENOO95tvypR9aZVDUxVXclZFY+5SJvCmkAAUJgj5OXaOWhOiyu7ZpKlA4HnGJiO+Bpyw
	 eeqpfZGPdPXszl2J77/3rDxgCuILcH9yo5c8yPBrsLnFEI3Y1pWSrkyjQPvvhYj0M5yC4
	 gsKFv0MR8aaTXjxGnNCtDUAAp/NYm7hqCYfTVzTvRS/JD8Li2+d7zjTyRwaKQhHCKVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R1TBHSM+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btWWiK3B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4C7606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4C7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R1TBHSM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btWWiK3B
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pXj62019627
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:08:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=; b=R1TBHSM+M0lW0AAT
	W2XEc1GfT/CuCcbdsheODAjHAKss/Nl6ORA/z68llIKSzNxhZ2NExJSlLCpYbIto
	nqxFH68NVMoL+0Lu7j2GugqR3m4acgXgFk97e+tFYzoWlYEG5KCFakOUmIR4zTsq
	A/L1Tui1S3ZeCApDQtcL/i24KACC0ZKmlER4yf2DVwujtA7CzeQmH4+t6dbvcAE2
	LOcWk4Lk1UrEUigajs22rat24HxFZPPiqUGFt8SfeUa3uGYmmIkb38CKXVB4ZhNz
	awSkZH+aWE7tYMiup8/z/RdB2aYG6+7f4QM82mPSU6dnklNNynF7ejMT6dnN2ROq
	+6mmyg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u221-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:08:14 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso739798a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987293; x=1797592093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=;
        b=btWWiK3BuE+Nm/CcFHuc/irgMmBIXxQOuuzxnw7Xx0SV/CEz5FzI3MUDwrkw/M3Ebv
         MN/JhLdBDr4Bnl2/5J9xiLznqSXxf5FUtMOSH/t1QA1fZG5mZQuqvJvs1+Ve1FLPeymU
         WFJcGFVg6FwQgbWwmtpxuQkagFYxxWnLAH1y0Uim294zWbcXUNmFsnnqFKIlj/zLQj5I
         PW1zqTNmZzaE+9G7uTY7NLrQ7fHJ26cUo2tK/vF4Ado8Sec7JYnsQr2JMx8PEGp+p75U
         vQALzFj7aIUZDZcKlENAwErtirI1Kdu+fKmgtCT8VsKuLcee/jruqnOKjVT9ny1nTLu/
         AIKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987293; x=1797592093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=;
        b=bzdVEhQS8l1I/CaNcdYM0+C0Twld+wt0sGjL3MM9hFCpy0nTgnCG2Fb2pJr3JbBhhI
         t5weiS4ETheWO977scnOyAPeLCED2wU/o+iWf103VCr3xKCt7DUjShTvly/aorl+rD9u
         E0YesxkdRn92vg8EECHfjZg2dJUHijnlPndY3Rvtd6FegLcU9PkXYSNpyGpyaGDjLzxa
         /ge0R6u9sfgVBKNUhDBiMqmmX9+aIvVZTk4LOQ6X/6GMOwRRynKFLvJstdd7c7lDAHZ0
         GqLi6niR33BKABgdRfqb8QzRmYHu8Kr5pdwMcTGkPE2GGDFT3PHQjs5DOe5dKNMv5Rf0
         ZbKA==
X-Forwarded-Encrypted: i=1; AL+hErEqtA1AB/EhK1aADTks7b5m/uDIZJFtCPQnPvnrJTquxNI2JWwcpclON79TXpjWXHhEEKzjWIYxYp4L4fKU@vger.kernel.org
X-Gm-Message-State: AB4q+uGIHeQHLEqZqD7CaGh9bzYo1LASWwULNHL4pmspfIy91vYXHjSR
	gr0QKPuvOsEIW+snkgUVhEMY2qEzpCAt/et4e54CwhgN0lcfFX5YwTvK0tfnnxmjjOt5q/XXVUj
	2QmbC6FeoBNB+BGWypyCQXNCMIYCoKdLLUFjyCYy5wsItkXjc3gomRzN7Ap/rtna8LUFnaXMjYr
	99
X-Gm-Gg: AZFdTZfn+jaeF5j8TFWau79D+2cEaqTNdUW9Vpcx8vkDIwsFRvqsND2v/N42ykCqkeq
	Y/LlNbQix0nQjLh4ExrnJCizvq8t+GtybbvyN+PdUu++H4mruhQSp+BAkiNsskei4B1JdvCw1m9
	QI343SZESPsKIRCQOr05iykzHQtFHZAgNx8JwxgavbvXKCXvefv201yG/Ox35d+ujWJikxJ/ssF
	dviG1es57Zm60x4B9rUWBUwJyzv9wBMM7JqgVhqelYgwtBq8V3ov7wI6qsDYx8QH7fKsNIwr7hX
	Xcb0AGfCap7c4LQVd0J57nq95m9AXF8lZypdL4INjIt+GWLz5RQNPROXXBGpVIxNl4kn0gJbUri
	MC6eROhvsuFSoj38G+7GyUcUUMGHrINH1Mhh5NLCmTkAy6AAFdg427g96SFKDIYUUZ+NlqODIf7
	qQGKj16KU=
X-Received: by 2002:a17:90b:4e8f:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b8ba7fcdddmr1813092a91.37.1796987293463;
        Fri, 11 Dec 2026 03:08:13 -0800 (PST)
X-Received: by 2002:a17:90b:4e8f:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b8ba7fcdddmr1813064a91.37.1796987292939;
        Fri, 11 Dec 2026 03:08:12 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf487facsm3207893a91.5.2026.12.11.03.08.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:12 -0800 (PST)
Message-ID: <77c5008b-87a3-40a4-8b28-ca54fc500e96@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:38:06 +0530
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
 <8acb1731-4ab5-4a4d-a275-ba0099eb917c@oss.qualcomm.com>
 <CAFEp6-0foqcPHsqqrpfsh8ZFSZNY7Scb8q_R_qd2sGfJjj9ycw@mail.gmail.com>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0foqcPHsqqrpfsh8ZFSZNY7Scb8q_R_qd2sGfJjj9ycw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX0UZoHPiBv5KX
 24Pf1lR+ymVHSp8eSGoGxAkfwkg5BZuD7QPn0u7Mt/Drd/QmN/r/ayzJVbI4Wu6y5upj/ijTnlA
 I5jHbyugLxlfGHIVQVEYJ+kvem+SmiGTJKxnOWF5C8/XIr9dmOGhYEefQtx1bXT8CpOyp02q45s
 QeFULu3R8WaGwqMlWC2dpUDs9w2/UGURDYoS24lj33mx/fMqryV1KUsznFVe3b8FpKPDxg0MQcK
 B5RN4I35NUOXXxjXySUGG3+zKKDJYqxBe487lXZBVtuZAK53RrojzQeXirkIQBLJ+VBEFk9obrc
 vcj9//widmi1AFLkhYGTC0KaGlSi+0iJw3fXGTi24hqY83dBm8QlgV1OouAdjU2IoK29yoCdQSU
 R94zax4tLwY337GfjGFSvSndcJA+zZjPoMtdJ555UpS4UNXhYN2xiUgWxVqK6PcZleCeQ4H6Y53
 RFWl44sM2mHUMixE0LA==
X-Proofpoint-GUID: TapZKNOE_gl2eEuKHWlhhi5Lx-9hM9ux
X-Proofpoint-ORIG-GUID: TapZKNOE_gl2eEuKHWlhhi5Lx-9hM9ux
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfXz5+YhZmnPi/x
 /2hEEdrqmBhB7+NS/5uS099pFTUdHiEYJwRg4XQ59a5qgszGaKyhmOf/ZckKQZCMGhy2yl8fubi
 Fcf3hXDGsqP7/Agsx995gO3u7s/+RDA=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bd99e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=0GLngEZdF33bXnjAhpcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044


On 11-12-2026 04:24 pm, Loic Poulain wrote:
> On Fri, Dec 11, 2026 at 11:36 AM Vishnu Santhosh
> <vishnu.santhosh@oss.qualcomm.com> wrote:
>>
>> On 04-12-2026 12:52 am, Loic Poulain wrote:
>>> Hi Vishnu,
>>>
>>> On Thu, Dec 3, 2026 at 5:11 PM Vishnu Santhosh
>>> <vishnu.santhosh@oss.qualcomm.com> wrote:
>>>> Newer modem firmware can use QMAP to carry several data connections over
>>>> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
>>>> BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
>>>> bit 1 is set in the signal byte of the OPEN command it receives. The
>>>> driver always sends 0, so QMAP stays disabled.
>>>>
>>>> The modem sets the same bit in its own OPEN command if it supports QMAP.
>>>> Remember the bit for each channel and set it in the OPEN command sent to
>>>> the modem. The modem always opens a channel before its network interface
>>>> is created, so the bit is known by the time ndo_open() sends the OPEN
>>>> command. Firmware that does not set the bit is not affected.
>>> How the user side knows it has to use QMAP/RMNET vs using the
>>> interface as raw IP.
>> Checked with our ModemManager team on how this is handled in userspace:
>> ModemManager selects between QMAP and Raw-IP based on the multiplex
>> property in MMSimpleConnectProperties [1] (for example,
>> mmcli -m any --simple-connect="apn=<apn>,multiplex=required", or via the
>> driver default in ModemManager).
>>
>> When multiplexing is enabled, ModemManager configures QMAP on the modem
>> via QMI WDA / DPM and creates rmnet interfaces on top of wwanX;
>> otherwise it uses wwanX directly as Raw-IP. Echoing the signal bit in
>> the BAM-DMUX OPEN command is a prerequisite for the modem to use QMAP,
>> but does not switch the channel away from Raw-IP on its own.
> So, does this mean that a channel opened with BAM_DMUX_OPEN_QMAP can
> send and receive both raw IP and QMAP payloads?
> If so, please clarify this in the commit message and/or an inline comment.
>
> Regards,
> Loic

Yes, the channel can still carry either Raw-IP or QMAP payloads
depending on the data format configured by userspace (e.g.
ModemManager). I will clarify this in the commit message and inline
comment in v2.

Thanks,
Vishnu

>
>
>> [1] https://www.freedesktop.org/software/ModemManager/doc/latest/libmm-glib/MMSimpleConnectProperties.html
>>
>> Thanks,
>> Vishnu
>>
>>>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>>>> ---
>>>>    drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>>>>    1 file changed, 11 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>>>> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8d6a8bb52dd9fe89 100644
>>>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>>>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
>>>> @@ -32,6 +32,9 @@
>>>>    #define BAM_DMUX_HDR_MAGIC             0x33fc
>>>>    #define BAM_DMUX_LEN_FROM_DMA          0xffff
>>>>
>>>> +/* Signal bits in OPEN commands */
>>>> +#define BAM_DMUX_OPEN_QMAP             BIT(1)
>>> It would be good to make the name reflect the field this bit belongs to.
>>> Perhaps BAM_DMUX_OPEN_SIG_QMAP
>> Agreed on including SIG in the name. As Stephan pointed out on this
>> patch, bit 1 of the signal field is the dynamic MTU bit
>> (DYNAMIC_MTU_MASK downstream), which the modem requires in OPEN before
>> using QMAP and 0xffff-length packets. I will rename the macro to
>> BAM_DMUX_SIG_DYNAMIC_MTU in v2, so the name stays valid if full dynamic
>> MTU support is added in the future. Does that look fine to you?
>>
>> Thanks,
>> Vishnu
>>
>>>> +
>>>>    #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
>>>>    #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000)
>>>>
>>>> @@ -90,6 +93,7 @@ struct bam_dmux {
>>>>           struct work_struct tx_wakeup_work;
>>>>
>>>>           DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
>>>> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
>>>>           struct work_struct register_netdev_work;
>>>>           struct net_device *netdevs[BAM_DMUX_NUM_CH];
>>>>    };
>>>> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *bndev, u8 cmd)
>>>>           hdr->magic = BAM_DMUX_HDR_MAGIC;
>>>>           hdr->cmd = cmd;
>>>>           hdr->ch = bndev->ch;
>>>> +       if (cmd == BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->remote_qmap))
>>>> +               hdr->signal = BAM_DMUX_OPEN_QMAP;
>>>>
>>>>           skb_dma = bam_dmux_tx_queue(dmux, skb);
>>>>           if (!skb_dma) {
>>>> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
>>>>    {
>>>>           struct net_device *netdev = dmux->netdevs[hdr->ch];
>>>>
>>>> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
>>>> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
>>>> +               hdr->signal);
>>>>
>>>>           if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>>>>                   dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch);
>>>>                   return;
>>>>           }
>>>>
>>>> +       /* Use QMAP on our side of the channel only if the remote supports it */
>>>> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPEN_QMAP);
>>>> +
>>>>           if (netdev) {
>>>>                   netif_device_attach(netdev);
>>>>           } else {
>>>>
>>>> --
>>>> 2.34.1
>>>>
