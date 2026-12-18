Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616106;
	b=n7N33Kd91GnRzk9ERXdnFYpMvE47+w7oyuCiwgsbXZmVU/YXxWFCdHl6gkBVWy0MA6cm
	 0xhrPrPWGYW0Q+IWibEUswBv6lwPjYzGQ9n31nz+vzhOgu2xbhoyF2Y8qwQa1W2GPem1b
	 mBe6VJSVgeS8qZlDfVQpk/+125nKWMZgH8fV40cb+tUU+c48DPu6tlGonb2ixqFRTg2wY
	 EiXWWyZpmGlH2mvos3fkCQgO9gQJ2ZCp/yPZRmox8RLc57TaPzN4vDZyG7tjHh75ybjxk
	 nNFlp4Rcra9RIu99VXbkdZyBlC0dNqTG1N+LL0xzvYkTTDo3xREiCSDAdEC2ZqloilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QZiWac8w6az9BWPhIZ/ldvU0jaP2P6nHHZNuIGK7nQ8=;
	b=MwDegRhYeUt+epmKivs+7wEMFqnrWYdXC38ul7veknjtFbwaYsKLHWp7rEGrd+HdkGbJ
	 ftv8vnlELGVwvMoNdHI4GH6Ovzqg1DOnqFi9q6WeawI/oEqXrHgd1Z2vAETFzLLDjDjkk
	 j6piR05zIUhcKAnBzbZdzIHuzPYtUYELPWFxX0q/is+OqMMD5JhYeiRcNCdvw8QuH1U6n
	 9FHq/DNSiUCPMeOQwwu96uT1XzTQ8F4N5T1Pl8xerOmtsYeeCgEw6OgdZ0cAyh8so990X
	 wxuluH9ymDcOnfIWCffoEsxWeeWtgU5kF0wZ3iCUmlkILlVhunHH983I6duQLB20RNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eTEeFzKR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Zcx/AJPA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD30606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD30606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eTEeFzKR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zcx/AJPA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtvgo115766
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:48:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QZiWac8w6az9BWPhIZ/ldvU0jaP2P6nHHZNuIGK7nQ8=; b=eTEeFzKRp6nmew2m
	wuELqVQTnaGKtlnpUIr5Scqgq/sRTyGOwQenq0HGCo3C7ISqWdIyoe6wf8zA+emR
	oFpY8jKKOF1CrFNE7uhSgCtd5g/pDgNA+Yb7AZ8ymMaNe3+8+m2SZJe6DlyzaDdl
	SSJD/WVBEgFzJAfhiU0vxuzJ+D1Mph2rvpgbv4Xp/olRg92TinoAWyex/ULQjgeA
	RNuozB8hhIii53PARLj464PLv2fIEyJaSpbGDdLZDyC5UI0xWlCfvx4NNZG4foA5
	TcOs+M8uJfZmB5PUOYY5vpNtYhL/x2awKnfKPpnU1ZyZ2Upw4eH/Ht3XH1gNLXnO
	h6upvg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaan0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:48:24 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso989266a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616104; x=1798220904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QZiWac8w6az9BWPhIZ/ldvU0jaP2P6nHHZNuIGK7nQ8=;
        b=Zcx/AJPAWylNxliZ/bps5iNZO7onikPV02ri4lAJqBn561so1jEYoL2RTEnUgdMN+8
         +IOIDu3IenK9G9ZEOSGMeZsgMjA9Z01cd1/+NeTtzm//ONBZvySzdCBKmchtzQxQ4w2u
         x0L0BxOIDEztmqrZ/ZetO6cSIkxFfRI3/G/2mzihVmzJ7FHJnggrG4SWha3H55YvXhuq
         NlZqHotPh6kqeQr9x264JAFh2AFlkqOdCeB3Wr7usRjAQ7kmTLU00Odwdd6Yg+r5ygAz
         gMm0t0sASGcfjvoUsC7vP8CnkWprVFWhAvdRpH17jfbZCQyYkiXdWcEHWjJpJuUCozcC
         +THA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616104; x=1798220904;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QZiWac8w6az9BWPhIZ/ldvU0jaP2P6nHHZNuIGK7nQ8=;
        b=Y8RWiUV/ejnJUqJts+WpuCYlAdDZLKjPRWGz7F//cpn006tuq1h3hjPYMuBdU1MOSo
         Egx0eXLhMA4VQRF83iA7FrhlXhZgNgrkmIgPOKXOiZKFmo05S0SKFbd6G3bK7fWX02Wg
         9W2EzI3G5ajSkhZnCAmZU8irBvAMj8MIhVbAXyAY9oOFbWG0hadhZ15wasgv1OC7uAaB
         nC3e1xJhcdz84dBehK4ox51dmvsq+lbbjCKj/352g84yL61LytOiGMauSYbKySEPHNRb
         kYHf+EqHD1BsISsW7YCEbcit7TAE37cXgpUS/q3P/2/akJpyZTjtaqUBvo8B/ihjwkl6
         RC9g==
X-Forwarded-Encrypted: i=1; AL+hErHcRu8YNLKW9HRS+FxVzP9Hko9gf1dNHZGiQ5b0WB77XhV0ijTt0lS4Fkutg+anBt9vtAPJqvfsh8+JiERp@vger.kernel.org
X-Gm-Message-State: AB4q+uE1RRCEXxFLn8+aTxyKscil51ok679k67MhYukzDzkvUTVmCX48
	snNuw6FcFT1KzFWgtSGLiJOruSbECPokgXRpKaVJw26elMLJOFJ7/P4tSDb4C4NrTcxw/9Ug4Hy
	FbtbOsuNRCfIGN82VVGcn1mTw+D1F6889xLHjbc0UsK1t191YA0i1zBxKDS8XqlTzg5y6f1wnRa
	mJ
X-Gm-Gg: AZFdTZclUPi5/e2GCjD7YbaPmtNU4UNJ6ffyZrGmi3S/qXHfCscNLjiWE2xvqMOJINo
	RdOqD8NPblGIpG4nSE/YyPM06YpkqwaFUfaDWMifDgTgHkm/1fw4WxJtW21cFasTsb2rIgclTRu
	yZNXyt2d0nnAgLyd2xY1wvImfs59c9fk5ATX5II8wYJ7sfIufj6JdBa3ZYpoavNv+L53rRtYFnj
	tUGKGmRgq5D9rD8tVBTc31I18yCt2OMHxk7EsKdoOn/l9N+kPe/CnLeIbwLkF2QgfkmDhFNlA3x
	llchZGE7Rx02eibffujA34wODqpJ2tXGyYOhNwGEIzwAmm7Ufjm7djSY1RYjotAVe8If3fJ24OM
	o9rDDENzjVaSC4sT205SUE0JsIizONsjCxP1T6wSiHZ931C34M6rEbsNErn3cr3Evyr3IYCvpYB
	xP7yib9WlYp4X/QdBtiAURnnk=
X-Received: by 2002:a17:90b:5788:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b9a5507bdemr437302a91.6.1797616103945;
        Fri, 18 Dec 2026 09:48:23 -0800 (PST)
X-Received: by 2002:a17:90b:5788:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b9a5507bdemr437288a91.6.1797616103445;
        Fri, 18 Dec 2026 09:48:23 -0800 (PST)
Received: from [192.168.1.5] ([106.212.253.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a4b1bfsm509606a91.4.2026.12.18.09.48.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:48:23 -0800 (PST)
Message-ID: <542bdd53-bfa8-4f84-b22e-df48cfbd5076@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 23:18:18 +0530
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
Subject: Re: [PATCH] soc: qcom: pd-mapper: add missing CDSP domains for Nord
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
References: <20261215-nord-pd-mapper-cdsp-v1-1-c2cb25ff65b1@oss.qualcomm.com>
 <ayErJ8SGOK_i_N_j@QCOM-aGQu4IUr3Y>
 <fcffe7e7-0c83-469b-b04b-e8c315a52a00@oss.qualcomm.com>
 <3ncg76ztw4agtocjmidmazbfpsefsn2wqdz2ldyqo7golq3bcz@tgjtubsgwm6s>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <3ncg76ztw4agtocjmidmazbfpsefsn2wqdz2ldyqo7golq3bcz@tgjtubsgwm6s>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXxpPdhF1yj50/
 Uf+UeNDqQ+p8A1bjrnPZtB3jxsvdluLr9QUW5+bhotdqO1VCqHzFhNWr3EM8GFB/YW0iYizK6jH
 /u9EQuvQnlOP90PYrH/C6KaFfE7o8z+kBlWoQ6SSs4uYHiPPoWT0OmyhingYGTsmzfbHpBO4z+E
 xiApyCJPjzzcSqBzGlVlBTU9XrdfMRFRtXGwyeffyE5Do8mcxZ8+8bjhAnYtIW2hgiClquogvtV
 GevRMyWYHOV6IjVq2Hs8d5bIQHEokdUmtOFOUv2nHOhXBd56N6dvEZ6dI74hCrm1ER1oNw31XyA
 ff8fbPdJlNetEVduFjAm/9DShzobNLDqGh9i4v19dGlKFlto3TwpWOfpptQt4kEFDV5Y7Gg+eux
 ROvSUwvbqjaX6OCwRrqkr1F6U3SoYNOnhW7UqZ7epqQZPokfqky44zwB+k6h6CDqD4pUePWtXlM
 JUPd6lqdIrRLFAJa/dg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2571e8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=mTh/9QAXypCJJY7VEtdFqg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=X0nfsYCHUMTN2taq9CMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: NIgg8JKO-6Z9yBiGOwOcqJrI1nT7NUH_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX2iB5jQdn4XKz
 +jTbe/GH0oUT1BknAZWShb/NC75ij+Y2MvxYGnIRyYWYTsWlyjn8NdNBQ/BxG47wH2TJqmqRt/5
 BNqTqAEXk/ZFd6PZPVlJ6mAqV523+bc=
X-Proofpoint-GUID: NIgg8JKO-6Z9yBiGOwOcqJrI1nT7NUH_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070



On 12/17/2026 7:51 PM, Bartosz Golaszewski wrote:
> On Thu, Dec 17, 2026 at 04:20:05PM +0530, Mohammad Rafi Shaik wrote:
>>
>>
>> On 12/15/2026 5:27 PM, Shawn Guo wrote:
>>> On Tue, Dec 15, 2026 at 10:53:52AM +0100, Bartosz Golaszewski wrote:
>>>> Each of the four CDSPs on Nord runs in its own protection domain but only
>>>> the first one is listed for Nord, so the locator doesn't report the
>>>> domains of CDSP1, CDSP2 and CDSP3. Add them.
>>>
>>> It seems to contradict with what commit log of 6efbc32fc895 ("soc: qcom:
>>> pd-mapper: Add support for Nord") says:
>>>
>>>     Nord also has four CDSPs, but they
>>>     all share the same instance ID and root domain, so a single
>>>     msm/cdsp/root_pd entry covers them.
>>>
>>> Need Rafi to comment.
>>
>> Yes, that's correct. All four CDSPs share the same instance ID and root
>> domain.
>>
>> There are no separate instance IDs for CDSP1...4.
>>
> 
> cdsp_dtb.mbn from upstream linux-firmware has four devicetrees for
> domains: msm/cdsp/root_pd, msm/cdsp1/root_pd, msm/cdsp2/root_pd and
> msm/cdsp3/root_pd with instance IDs: 76, 125, 126 and 127 respectively.
> 
> Am I getting something wrong?

I might be wrong, but we usually refer to the cdspr.jsn files to check 
PD instance IDs rather than the MBN binaries.

I noticed that Dimitry removed those files.

https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/qcom/nord?h=main&id=4bfc2266dfd59112490e7dd113548ea606723f96

> 
> Bart

