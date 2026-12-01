Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149288;
	b=zga6WJ/a+Y4/OMvRavtiS/lcovnJiBz3cvbWn3+hyjKtWstp6sjcqRtkfvCsF3OuLlE7
	 gfRATNd7Lg8S9Xn8mYdZcDHDUEkH9Kd+OtHMfCVr/gWm+87iWZSQiNxvNToRKstvRs7T8
	 fJ2TinDYiOvA14pusY2VlJBsYNt5vAySAWHMcATsyTLnPeIU7LaieTquztN27znEBm8ZD
	 I/dbs3ylK8rhGxlLN6N3XB/egL/G6Lf1QyVFYsdBTtbL0sktWCEeyW8JGkedCl6KMKylC
	 v1EPoeFnAHGMWwJLyrfyD0VwLbyzVQYqhk0cowrhvufyTgq5ZWZw2oN3OR1Zwj8lVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=48nWN32OF/2V19W9P0+zCra5DuCkp4LlzCQ0q29tIig=;
	b=NRHuFHpMPoG6xPxWEqFgY7iBux88umCdrrRm5QjHvbXXz8eTcod7OYYriTHyi6sQ3red
	 Lqs9SW2P2j9l6S6+2apR9sR2tgf/zhoYypJJh/AVoBncDxDVt384ILlLXLrAM73WQLZLN
	 V41r8XwhyjNF7tG/GBst83xeV1CgUZvbBH8oTiHKOckvnKrXx171sN89d3OmDFCB4exXl
	 oZkn/m5P1QBI7DuRxE4/vKruEWCy8JIuXfkHppr/715Q/4mhNwCdkmTmwD/Xwr9UnKwUy
	 rHD25JkYdrcz1m5W+5yu5oEEyTdq77T/hVJCj9wUhrdU4FEmtPPKSlpYQJwqe3fuaTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNP3wMSE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bFTDVj1S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2ED606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 18:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNP3wMSE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bFTDVj1S
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7ZBY1576904
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 18:21:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	48nWN32OF/2V19W9P0+zCra5DuCkp4LlzCQ0q29tIig=; b=XNP3wMSEtyJ89+8t
	1GeWldOIkFbaDYpC52Ep41Wfh1b9WqEX6EW6wtOUlM1B9vViUczw/OU5SL53iZl5
	LTXir/vO4tBP9FzjgOOKAPbp40BQft+91MANvXKF7ME/kXyAbV+7Uv2WdavNo2Kv
	8Dqxx2CToxc7hAno1mUxK9VStmRHUepW9uXiPtplTbQTjTr6FLUypoxBX2EyvnWk
	8RzbQf5SRLtG9AVAuMdlV40pdyQBD9UOuGNbofY3an9RSM1/eG3XtyKLtB5k/DAZ
	0CXjxbrPq5Q+wV7g5ybQgX0Y9WnoEcmdWAHAnBQQlUb6Y1gwWZ5cx9e7yySHuY7A
	bMVXbA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa230ej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 18:21:26 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso9253298a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796149285; x=1796754085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=48nWN32OF/2V19W9P0+zCra5DuCkp4LlzCQ0q29tIig=;
        b=bFTDVj1SlMWND8YVmMpfHjvXaz6E5YjM7TCOKAJswttfNFZSAkfZyD/wKsa5Er2A5S
         Wx37R4+SWBttuVoEnkGbF4dTie1oEhaVVVfAv1jqrqF5jdesaEgNtKSTrRoKQGOCy4ac
         EFx9f6QXk95pb574AVh+MyMHNwapR3bXvWopXFOXFQigRpuYjET6aJEC+WHiGHKX7Kel
         VvCk9/Z+R0q7qwAP6qZdjD8BaUg1SBi4RVFQS8CU3/nSZvDQHC8izaI0SN7K3NwsT9An
         TTiVWm6AlGomLEdeFMu35cU07RSUkKeo0FuSh16ZQ05kLkdpiIqJC8CMLRR+4x/67m0O
         JZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149285; x=1796754085;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48nWN32OF/2V19W9P0+zCra5DuCkp4LlzCQ0q29tIig=;
        b=1gLDGu209XPfYLGB8rXFbhcoFEBI+7YZHOszhSzKXKG0KToxnNhgo8E0ZxFUDqBrmD
         EBEZVFlf+qVoWfQljf0qWifCRXcrIUWPqyeyt4Z+7r8k6YK6O56tIxUF59NI+SmapHuq
         IIZ4rTIwwp9X5vGdRA4BcBaMRqttnfYl6ytNfLPHQBaOJqqjiKpWYd5D4RP9vnsO0oPE
         9J/QE6NV994tHQeUSFiE4XDfj+pis5tLTVRkNvrwtB7DO9jKs0xm/voa2dTYf6vK1ZSC
         AV74KhKeZOQgt4NeTdGJ0/BlA3Wcq+dMNtneTJ1PNJSCxB7+Pze7XBJPzR3u4evKEhAw
         2+8w==
X-Forwarded-Encrypted: i=1; AL+hErGeuO2gqsKq56ZCpx/Q1Kp1/cypf6YfCDZJh94MaRoT/zZ26P8XlOCjxS7PZoAm/qbDRV+cuzqOIVeoiV12@vger.kernel.org
X-Gm-Message-State: APuU4Z9v59gL0MUpO1k3sR7JU7ea+LpwnayUQHkWIo9wmO8ilUfjm8wH
	DCAZ3CrYVJo5qOTChfI1/Ss5cEX2z7bBUaN8vLpQtPGryMRdSxNKdIUilo5tBQOwFH9vTTokjm2
	5g6khbgUvO/LJp94toFC/n9N9lAI8WNOAgsGQ7m+4zvHUWnNlcQdWA4Fyake4KTlGdIH+
X-Gm-Gg: AZFdTZdPMBHRcCfy11C2qyiPdSeI9Vg7idaXb274rSMV8X+0aVciWsifZYrGSy4oraP
	/HjUIJbL2r/KiCz0UxRbTGeeWDf+8fCw9dq/MM0UMhMEqX0mVbcXxt8IIhh86sOR3uRzQOrbEoi
	jqei5xBdt9Xt35hoz4JIXWLKubNXAt+Mcn4jp0lZ+gB2Fig/16vgybl2COlXGWixSXTsBfyA7X6
	C1whVhYeXFJdSPyexpqsWsUp42kUhSBXia7B6GVOGWOeQFdd8+mxWs0/oBdb1PMD6/+FuavEeeM
	F+PdrR1SmnXN6xOeiRj87nopdxc9vqzjaNh1NJQ/NAaVTdzg8Bm9Hhf+DFdJ49/a5l0EUVAWN6F
	jTbwdzHHj6vKpzUhwI7j6mdDCfUx2DT+1xWIS5c3B+QFeZmroaHWiOd1lge8aSkT6+i/0mMoNQE
	goWEhwV28zDl5Et0bZ0zJqKt62Q6az1G95D8lfZl4=
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr33182291a91.34.1796149285286;
        Tue, 01 Dec 2026 10:21:25 -0800 (PST)
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr33182272a91.34.1796149284794;
        Tue, 01 Dec 2026 10:21:24 -0800 (PST)
Received: from [192.168.1.8] ([122.177.245.224])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm27003066a91.0.2026.12.01.10.21.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:21:24 -0800 (PST)
Message-ID: <bd837393-0a50-4239-a80f-876345aecbf1@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 23:51:17 +0530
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
Subject: Re: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
To: Val Packett <val@packett.cool>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
 <8ce228b8-b148-4454-866f-64099c34e9ac@packett.cool>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <8ce228b8-b148-4454-866f-64099c34e9ac@packett.cool>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0f1026 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=+ByU4qXqoMMfN2DNRaUv8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=0P3_T1nupSFQdCrnJ7kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: EE0hVm9rOf9-Bk9wPDCKFFaqOPuQ51Zq
X-Proofpoint-ORIG-GUID: EE0hVm9rOf9-Bk9wPDCKFFaqOPuQ51Zq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX1g+J4qRUWPFj
 N1vzedCE7KiW+7hw+B31J3oWQ6bqY/d9UuyGqp73VtPr12Np/sOjQm/9TddXruIL0GwXj/0aYMp
 R0/241Ym5qH+5AmcJzoo2qanxUtvywg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX9cS4MQX4goNV
 1FrCB0WG2bz3M7cDsmNuijjVmOKbN6ADhY3EtMQMhP8gLcplG+3cPcIoGblQOzMHVH+ebNqor0+
 2rJw5oBCSmtJPeyxONJMdpvEvgnX6bQZ7BMRrZGPVTaUyOKTS/CbjErLgtxFeb4/Qx9Xux74Foa
 2E4aYH8VnRyozF0+EZxYr63BGHm85TuMrMn2w0soTxZ9P86y34We3/uxMgaIPku+AuRg2YZBapb
 movCsd35ry9R33S1JU8MajO14HMgDc2/WR3Yeynn5RfroUONywbL/VZBqaNoW0KPsyM+N1iWyS4
 udfm3rdiMofLyJHVGFByGbYBb8S6kX6twHJwbuUjNur8wYrRgWINabkYQDHO+XUM1Fod+Ez4e5U
 zdkSMmTj4gZxxYomD/af1EMQcMmROBgeUv+ZtrpdrhWMwcVXD/sx/BNVX5f3muhB0sbCArHxbYS
 4OOHufVeioaKw9Rp7hA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010073



On 12/1/2026 11:28 PM, Val Packett wrote:
> Hi,
> 
> On 11/30/26 2:41 PM, Krishna Kurapati wrote:
>> In host mode the actual transfer speed is not known at probe time. The
>> DDR interconnect bandwidth has historically been voted at the maximum
>> (SuperSpeed) value unconditionally, wasting power when only a
>> Full/High-Speed device is attached.
>>
>> Add a USB notifier that fires on USB_DEVICE_ADD / USB_DEVICE_REMOVE for
>> devices directly attached to the DWC3 root hub.  On addition, inspect
>> all USB 3.x root-hub ports via xhci_portsc_readl(). If at least one
>> SuperSpeed connection is active, vote SS bandwidth, otherwise vote HS
>> bandwidth. On removal, drop the vote back to the idle/unknown level.
>>
>> [..]
>> @@ -749,8 +828,12 @@ static int dwc3_qcom_probe(struct platform_device 
>> *pdev)
>>               qcom->current_role = USB_ROLE_DEVICE;
>>       }
>> -    qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
>> +    if (qcom->current_role == USB_ROLE_HOST) {
>> +        qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
>> +        usb_register_notify(&qcom->host_nb);
>> +    }
>> +    qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
>>       qcom->dwc.dev = dev;
>>       probe_data.dwc = &qcom->dwc;
>>       probe_data.res = &res;
>> [..]
> 
> Seems like it might be registering with a NULL function ptr or something?
> 
> CONFIG_DEBUG_NOTIFIERS's `!func_ptr_is_kernel_text(nb->notifier_call)` 
> check fires when busses are probed upon booting:
> 
> 
> [   17.606811] xhci-hcd xhci-hcd.1.auto: xHCI Host Controller
> [   17.606825] ------------[ cut here ]------------
> [   17.606826] Invalid notifier called!
> [   17.606833] WARNING: kernel/notifier.c:80 at 
> notifier_call_chain+0x80/0x1b0, CPU#0: kworker/0:0/10
> [   17.607029] CPU: 0 UID: 0 PID: 10 Comm: kworker/0:0 Tainted: G     W 
>           7.4.0-rc5-next-20261130-uwu+ #250 PREEMPT(full)
> [   17.607034] Tainted: [W]=WARN
> [   17.607035] Hardware name: Dell Inc. Latitude 7455/0FK7MX, BIOS 
> 2.13.0 09/19/2025
> [   17.607037] Workqueue: events_freezable __dwc3_set_mode
> [   17.607045] pstate: 61400009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS 
> BTYPE=--)
> [   17.607091] Call trace:
> [   17.607093]  notifier_call_chain+0x80/0x1b0 (P)
> [   17.607097]  blocking_notifier_call_chain+0x4c/0x80
> [   17.607100]  usb_notify_add_bus+0x28/0x40
> [   17.607105]  usb_register_bus+0x88/0xb8
> [   17.607111]  usb_add_hcd+0x144/0x4b0
> [   17.607115]  xhci_plat_probe+0x4f4/0x6f0
> 
I did hit a NULL ptr deref when I was testing this but i fixed it before 
sending. I did test this on standalone (dr_mode==host) and 
(dr_mode==otg). Will try to repro this particular crash and fix it 
before sending next version. Thanks for reporting this.

Regards,
Krishna,
