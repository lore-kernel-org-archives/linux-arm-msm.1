Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162788;
	b=EuJgS5hNRqT3sDWka4ibHI8iXThhgRJsZdC468JK+8fc4O1VexOoRmpA4S8YcB675Jnh
	 mIi2QIPcwd9Ipt0jSGlNsI9PdrXyepbVUfQZsWh8isVfjGpA73C2GdPPPcAgJYVmNfSAg
	 jKCTwF3ghwmlK2UjyRb8UVe7MlnKwBTMNXMoQ+mGMXB4Oq4RtMN0qtCV2yK2oMr2fgNp7
	 8tEiscdL6rkkSE1xU+Nx2UjSU5euqheRYO3Wc0v82kVDkXhBsVL3mv+2K5ElgjzY4EZVA
	 sWs5icKW0qxbvAmej+PZd4NT95+0oSPAAz0v5vejzxJFB4lK0n5j5TffNL0eXsvtvTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mylITlndYzn2XfuC+4CG/1TA5KHJnol82mzYHpmFcj4=;
	b=0zFuxJM/ldz/iEXt0sJ67d/2085Y9k6vPE/GJUXs8qSPKj6DcJEhS0P3P8lp0ZUwF3ar
	 BMJKUY4qbI1+TX8LH8gfPZ3u01z60alOqmJGUmZKrluCdeTTz2mFJ9pR6NO/0AN8KxnGb
	 Vo0kBH6AtGKULRjv/2fIfX3OKPLmViW3TOVi8qQRJWQidq/0lHL8JqMERrA53+6N2006Y
	 aOB3V+QEbyR4aK/gL0Ljlk1gsWlPTbg+EBuUow9QsQ5C+/bGAqq2lMP2W3fDKhZ1CoAgh
	 ICjerldWOrXtjC3v9i4+DhR0JtwfIleYLzW/xDxq7iOUtjdvdq6BuUs1hWJckKnJ/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8DvGSdQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWjt4n+A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3831A606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 22:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3831A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8DvGSdQ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWjt4n+A
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0wP62540240
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 22:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mylITlndYzn2XfuC+4CG/1TA5KHJnol82mzYHpmFcj4=; b=p8DvGSdQ+Ur4WoSu
	YBqU1y70M0gMybpcrmeG9xujlHFqI5GEcEK8Np5w53NA/5DU9MFIBSR2BorW6GMG
	2dAmwjdNySRaTPg0Nrdj8e3cM+3SJtx07rIHEGD3ZPSFjJNkMEH4KXxh9ggQih2V
	8DGgVCeCl8cAMc8vxVggO0HcpXJbQxxYfDr8OegtggHa3vU9pemBGfDblnhUSRns
	gRbD6hHfz6BfqKFzd6/hT+ROhvR3rDvOzFVvc5GfvgcceLPOixKdhHU8//X908Ym
	+Ijz+wlomA9n3ywd1Ntjdl5IhETSXH7ndkBzcV8VN/N7M+nVv1VUtMmoNmckLAWX
	TlJEpA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vh5h2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 22:06:27 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386177b0516so5212910eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796162786; x=1796767586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mylITlndYzn2XfuC+4CG/1TA5KHJnol82mzYHpmFcj4=;
        b=DWjt4n+AzLjr4ZvhNMZp9WZFOSJejU5g7+JaPA4VK+lMWcI3pw9s9zlRHuKyDo1BpZ
         Gkttv48hYd2Vkx6vmz4fbwOJ/F4J7R4MnxOwlRAkaix0rArgBaPDOVIoSQHaZmJkG+WT
         HZHGnRbc4m2qKIW60v3xK5Xb56YSzC05sHz1c1/7N4j+MWldbm9ue3s5MZoHV7+c/N4n
         PdvN9Wv6X1F63D2MhnOe48yoXSROictvPPqdvLIz5EU80OMzoQcZgJFlgHi8GhGm1Sjm
         rpeNpkHGApHFi7HZ3lacPVnTmbdRaaIfVHYlNL2CyG3lQscYXVzpcidYkopwgIivxZpa
         sr/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162786; x=1796767586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mylITlndYzn2XfuC+4CG/1TA5KHJnol82mzYHpmFcj4=;
        b=hXMamrikAFd3o1u+CrHZP4cpXn1OEJjA5CcX5E79fNFIVWUVwTPfqeEiBFMAKGsJpT
         pKiXePqFVqk5ehD0iHZ/pdwN08dUUMAr78XFOoaYAaf2jn2rrn6Q4Sfva95+SlROQEmu
         MoG8T7zmnoj3UslbVIp/iH2jFeI5rauCZgUZMY1oIgl4OgOlyA6t5i90LjW0Ebc6kDP7
         gHMhqhapaz+j90agKjG2kF1HSU4vs+Qu0Z4BMK68U6eyDo6CrIX7AJjqfL4qDYPIhLcK
         xziPSrhSN8eoP75yKlIau0lbsS06MNeURRixRnXar/QQ2rRudRE1V1jfpUK+kiGqQ4L6
         Us1Q==
X-Forwarded-Encrypted: i=1; AL+hErF6cLVEyLSMbnqZNVqKtqkh2RlCVLZ51mMWcJI7yY9jDm0fqLG2rIipWJFRycgKKIZMFZ6X3DextaSmubyg@vger.kernel.org
X-Gm-Message-State: APuU4Z+pqlTcZ0LlIDakCwO2EUQlUZRjumlEbxbimtbDIidBbu+N+qTy
	6zPmrHPSmLtmISAL2XB421LUIHXjVQ7RIRp9KjGxhaJD2UKNtcJnKWpmlrqv8xClh4L/OQoyFOg
	wYKPpidmPD0a1aM0wuOSz0rXyprEONZKPaBiE3TbFS61Qru4DpH3oeNetp6V1ZXR9zTP0
X-Gm-Gg: AZFdTZcSaR5Y+I6i82kfS7OrBY/bC/NxSodrybuy1sROFgs5HjGRNVSbMdHeAi7+lgO
	rwM5Q5VxDtOgNaqQ37lgKZy945JV6rPzs/GWsKsT3N7n9sJBf5cHU1AEU14772EvwJYbxxt0PyF
	6xeQCjXXacsfAE+lgaTnI3oY3q9s5FeRfPkLRiC6AI3gFS9xSSsvsaDI7teIyeZ8mNPwcw+lzCN
	/PifV8xQVIOUpJgjKkBB2yQLmwydKEIGXMgcffFwVghzM6nCwWo0fovC0UyGZYX0L4ENeGEJOkw
	bmA/SY6Num0xnRZK0LT+8DyDOWfIcDRwFEhLhkd5C9waUCJXhLEWQPK41Ohc4v2DmVIPKxXYYFL
	fpAka7YWFSVyJ171Zr3YRpHZ1H8J2m0oCq+vyr8+KdMfnCP8OhiuuP7acHJKAFm6smYkCzdJ+6M
	pYDADawn6q/oBZ2QbGpQKhUA==
X-Received: by 2002:a05:7300:26a2:b0:386:b0ea:3263 with SMTP id 5a478bee46e88-386b0ea340cmr28393807eec.40.1796162786188;
        Tue, 01 Dec 2026 14:06:26 -0800 (PST)
X-Received: by 2002:a05:7300:26a2:b0:386:b0ea:3263 with SMTP id 5a478bee46e88-386b0ea340cmr28393782eec.40.1796162785556;
        Tue, 01 Dec 2026 14:06:25 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm106573078eec.13.2026.12.01.14.06.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:06:25 -0800 (PST)
Message-ID: <2cc01439-5efd-4c25-bdb9-1accb7f3bb79@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:06:24 -0700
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
Subject: Re: [PATCH 1/2] bus: mhi: host: Add debug port personality switching
To: Hongxing Xu <xing1989093@163.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <6b3fbc60-34ec-4b7e-bbc7-84a0ec5d496e@oss.qualcomm.com>
 <20261124124319.2316-1-xing1989093@163.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261124124319.2316-1-xing1989093@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX5dTfwqdIEo18
 DBxSYoHBzg5GtXavNC1SY+2Ss7OQ+clKwQ0ruBfW8WHPSbBzEwonAB350iO62ZZN2Wc/Ap0CH1l
 46gjA9Eafoqs0B88AE0d7steLlduzL2r9lXb5cV1T2LEZFPmiau7tRveOxEY6gsZdXeqHRfTYvO
 +pWEdgWmRsjbz8XgU3L3/rXVAbfkZEEuqAuFRjMxsFNHOA7dUUEojVlVjuWzqplwOckzEe06+fh
 wcjaFuU67mPvfazoXwjgvA/NqsTniCThYjWWsRhuFuK2zVGx1oUDITNhu4FZmbJKZlO+UL2tvkC
 p5GXD63pqVFwNt9N/CHQQGVDJO1waVEBAo9F6P48Ex7nRFP+IxNhBIKfbb4Zg9+JEsoTlDAXvjV
 Ol/jLCsZH8v0LOvi9laPwX0EQmwITvZQEAvMRZK+MOhhlp2/7xgijW05VYFsjWqR6m2yGqGmSfi
 aAiU5IRKhKBmtZFezqQ==
X-Proofpoint-ORIG-GUID: 5-LK8AaJsmPFRiG719jbU01dWVj_MYaR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfXxjU5W9eze/XB
 hmZKN3H9Zj7FxCSqZFDxlPslFQVwc6YnG3vsJZgJ8e2UyC2PPVwyNYm100ASw+FI1bwH1BOYlUy
 cUfrAZmXyS+/6BO6QIi0vd0HU2K8ncA=
X-Proofpoint-GUID: 5-LK8AaJsmPFRiG719jbU01dWVj_MYaR
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f44e3 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=vc3bFuIfw7S4DPCbS6oA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010088

On 11/24/2026 5:43 AM, Hongxing Xu wrote:
> Two questions, both pointing into this patch, so answering them together.
> 
>>> +What:           /sys/bus/mhi/devices/.../debug_ports
>>
>> Why sysfs and not debugfs?
> 
> Because this is not a debugging aid. It is a documented ABI that end
> users and provisioning tools drive on a shipped system, and it has to
> remain available there.

How is this not a debugging aid? Your patch subject says "Add debug 
port".  Your commit text mentions a "debug personality" and "debug 
ports" among other uses of "debug".

I'm confused, debug != debugging?

I didn't ask this before, but since you are claiming this is not a 
debugging aid, how does one put the device into this alternate mode? 
Load a signed APDP (Apps Processor Debug Policy) file?  That is a 
debugging flow, and not something that is easily done in an arbitrary 
situation.

> What userspace gains is the ability to bring up, on demand, a group of
> ports that a given firmware product configuration does not enable by
> default: the diagnostic interface, and the same applies to the ADB and
> AT ports. A single switch that creates or destroys that whole group is
> what is needed; poking channels one at a time is not. That is why it is
> described alongside the other controller attributes in
> Documentation/ABI/stable/sysfs-bus-mhi.
> 
> debugfs cannot serve this, for two concrete reasons.
> 
> The first is availability. CONFIG_MHI_BUS_DEBUG is a bool with no
> default, so it is off in the configurations product kernels ship, and
> it is a compile-time switch: with it disabled, debugfs.c is not built
> and the calls in mhi_register_controller() resolve to empty stubs. A
> user who needs these ports would have to rebuild the kernel to get at
> the control, which is not a usable interface.

What product kernels are you referring to?  I use CONFIG_MHI_BUS_DEBUG 
regularly on RHEL and Ubuntu for a variety of device types.

This is starting to look like a niche problem.

> The second is capability. MHI's debugfs already exposes states, events,
> channels and devices, and all of them are read-only listings. There is
> no debugfs entry in MHI that can create or destroy an MHI device, so
> this is not a choice between two equivalent interfaces.

I don't know how this is an argument.  What you are arguing for does not 
exist in sysfs either.  You are creating it.

> There is also a security reason to keep these ports off unless they are
> wanted. The diagnostic and ADB ports on a WWAN module are a meaningful
> attack surface, and a module that does not need them should not be
> exposing them. Hiding that decision behind an interface that is absent
> on production kernels would defeat the point.

I thought your argument was that these interfaces are inactive in normal 
mode.  How can they be a security issue?

> 
>>> + * @debug_ports: Whether the debug port personality is active, ...
>>> + * @debug_ports_pending: Latest personality requested from userspace,
>>> + *		 applied by debug_ports_work
>>> + * @debug_ports_work: Applies @debug_ports_pending from the ordered
>>> + *		      high priority workqueue, ...
>>
>> Are these optional?
> 
> None of the three can be dropped for this feature to work, though none
> of them is populated by a driver either.

So every controller must support these?  That's not acceptable to me.

> debug_ports records the personality that is currently applied. It is
> read by mhi_chan_is_available() on every enumeration, which is what
> keeps a debug-only channel hidden while the commercial personality is
> active, and it backs the sysfs attribute so userspace can read back
> what is in effect. It belongs to the controller because the setting
> covers the controller as a whole.
> 
> debug_ports_pending carries the value userspace has just written. The
> create and destroy work cannot run in the store function itself:
> channel devices are created and destroyed by the state transitions on
> the ordered hiprio_wq, and pm_mutex does not exclude those transitions,
> because a transition releases it before calling
> device_for_each_child(). So the work has to be queued on that same
> ordered workqueue, and by the time it runs it needs somewhere to read
> the request from. Keeping it separate from debug_ports also keeps
> "requested" and "applied" distinct while a switch is in flight.
> 
> debug_ports_work is that work item. It is initialised in
> mhi_register_controller() next to the other work items, queued on the
> ordered workqueue, and flushed by the store so the write returns only
> once the ports exist.
> 
> All three are zero-initialised, so a controller that declares no
> debug-only channel starts in the commercial personality and behaves
> exactly as before. I am happy to say so explicitly in the kernel-doc.
> 
> Could I ask what you have in mind here? If the concern is that the docs
> should mark driver-populated fields as optional, these are not
> driver-populated and I can word it that way. If you would rather this
> state lived somewhere other than struct mhi_controller, I would like to
> know your preference before reworking it.

You made a mistake, and I initially missed it.

You document these in the controller config struct, but add them to the 
controller struct.  That is not valid.  One of those structures is 
populated by the controller driver, and the other is not.

This will need to be fixed, but I think there are fundamental problems 
with what you are attempting to accomplish here which should be 
addressed before this implementation detail becomes relevant.

-Jeff

