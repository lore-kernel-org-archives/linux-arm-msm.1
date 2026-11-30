Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040567;
	b=YJBwwO3nj9lc4nAZjiXbK29Axa8OOtgAuM0cwfqlRjDnoViqKa6O0W61kBcT/2ri3ct8
	 XbPrAQOHHhOb7jzTG6my57eZfib+6s2Xg2JMThXX22sutjiPcLfkqfRzqlUW95MR73PkR
	 pQ5fvNz6MQy3wP6z6o3i9WcpRcnyZaf+VVbIcLXldoHFfNXB2MWfxW7T/l+ljIQYUGNhN
	 vPlb8JLWd6ZjdpDFd4EBvdYwX7SL/Nc4BDZ3eD4WhbBPwY8YkQ1Gias91EwCdoIC0lBBe
	 2WUkeIz1AvJ8+R6i0vR+btxf0w1p86dvSzC5jGx2461EYlTOmyEyRIwtJIoArgyDzDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
	b=3pgzZy84sgW9enHaxe1X1ZcI3hYESynX7DagjoDH+5kUBZjqfO+CBfm7r5N+olqSPV8h
	 du9sSW6vSouX6ll699WR2mSKIByxxBVQz1PsEawoAGCsNJR5tkMqj5X95UfpV8UMrF18l
	 8eVfo//FLDvvcsKqTX/DWiQv6hUJSKlLoHtZKQWw5A6vm3RoOcLb0iGKQd69qGDxz3G2O
	 Hm00H3mn2HsvbwID7PnJGw3bYxT9q5dSD06zvOLUFN8uuN71J3je5yflm0BHUmlZGV54G
	 oCHQ/qMYvX9hySQOeBVq7tA5WeydaW3uPq4LAfpITxFa34CJAJc2MJfX+FmsnH9Ushg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i/V945G8";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B2F606A688
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B2F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i/V945G8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3fBB1431368
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=; b=PPDyInTzZ4KYpsd3
	9wrCDfJP8cbV1IUtXe07gMv5Wti3lLnNqbj7Lu2bM0koYFqjWtLW+SJdwOMhVDwY
	3nRCPGqaoYYemLeNtfQL2PMWT6oFWeJS/wxhOVC114tqiCIBfo7GE+m9yRB16Fye
	wsteg3VuERvekXWfsCavq2s2OrmP3xOKWUngnfM5n04Fm2T6/u4mufyPSKPY7LhW
	Jz67k0U2YXGydJ0gdcFNuOE8RAyJxWMA8fQkz68f3zOvmhF7b0OrFBlhrWmIrwD9
	qN/HYPAb81XYPkOJ0lqGsNh3YacVuNKNxJ/aKR7Pvz/0XmcaTYRMnXPSq8xYonna
	iKpjhg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drfd6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:09:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3960dca5so84632185a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040565; x=1796645365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=i/V945G8h92Xrs8la0WQEfRZCYlqa39ihkdG4cOu6LNggfjGwBxVWqZo+BGp3GiLfg
         K0ImPEDfNLo3rezg5EGdO1c3Y7ohEWd4uziD5DMA8zsFM+MlDeCwE1/cT94CQ2rOV/tW
         gjVpSPTKDgio6gOO9aQrWepyQqcDl+cllxJXJSsM40Rk/8f6da8n9GmmM4ecTEDTgOBY
         Rb3eozhGnBkFNHEmIZ5x6s/kN1MChBK8juRG0k78lgg5c+Ake2fAKHeHI9aNbrqJ0ATt
         TUpZBcz3YDm6UYeznY9+GMdX/Xp91N5reR3NFcI9wCEg+wGA+7MNxCcrZjDQZBcFl8JE
         7Oow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040565; x=1796645365;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=JcLaiXHKo1hh45RoD59xjOOHfp6zydX89sK8duB6KZ4DM4YIF17b5jjv7zQGoZJRiJ
         BicD1gFOGafUrT6t15ZhyoExG/fokwzd0f2yvtY5OpMPaiPwrHPhHmCPwszNsdsKhxEe
         cbaHN0P7K3iXAo4/kJ7G7vtlYxXoIf4/lEVNK65jpUd30A+HLI8RotPqKJYrrZrtMIjJ
         bGNgJmTb0QnQUG39y9XxTeiiI+kFd+FBgU8ircXVISa7Q0ciA/jFwoo6Ehtiqmo5pHrc
         Z3Df5FcEWb/O6rKyiA+PLi2mfoc5otsN2RfKSOUqMVfy8+vQAouLeKh6svpH5Io2wgWK
         9shw==
X-Gm-Message-State: APuU4Z9KpnUmaMAXSSXGC88mCNabfXrpLF5sZ1leycAYti55lKvTV42v
	Lgdg6OmEwDseRBRQntDTyFzeiG+2WUTi95AU6z9QMmXgWcnm5akIe2o2sxkXFCgmO+oX8DBzuei
	h5DhEeBVe8ip/mgXozXG8gswko2ftY2daKsKnuPCHH2aG+y3aRS5SZDOVAXte9vpc2ecq
X-Gm-Gg: AZFdTZezZpk/7Q2antyxJnrqCk4H9BNCxck5Xzfe9IcrojKdxbZ/WaH5WK53rygjCQz
	3Bifb761CA9kP09fFGaq3mSRBgDXnTWNLK3hMYCXDbyTIpI8EF6d5lVc25fdGv5/6m+yMjYq8Tj
	O/p7gZOks73CQlM7Y/oOjOZGe7cDD6CRwIoIDzxhiNLJHHHGlNUtGnsphQgIqjQR6uQvQzGqG78
	di7inkTWCse5DeBbHrC8JwpOF9bf/g9lmz+gmibaVenTvR8Xe19gnENUb04BwqKvGZyGdpK9DMh
	vXvvIV6LZagVvvIWLvjdPocr6kt20bDYWhDrbWNeSnF02nchoyTtx66J6W2FUu03SULvQoYmfnO
	PLkG8xNQ7J0M8I0KfELM4xEfABGIHfiBE4rm6zLzJ4svHpgpjd7HJvWx9n1AcqjPBS1pSusY=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534604385a.3.1796040565337;
        Mon, 30 Nov 2026 04:09:25 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534597585a.3.1796040564784;
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1206494866b.6.2026.11.30.04.09.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Message-ID: <34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:09:20 +0100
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
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
 <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
 <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: oVd72oleUsCYLledOj8Eal5XBCaYvI22
X-Proofpoint-GUID: oVd72oleUsCYLledOj8Eal5XBCaYvI22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX9oHS3CODe5tk
 woTPLP1MfyjA4cdLszJBDzZ91k+0tk3CoZPcg52rbkjgiC8LbNnFnPnsCLOi6/xwTuyDYYhWSvD
 hAfBFBMJZU8k29hh5RqoXnpHzXXPowo08I/peqW9C4rj+xGXhU29gTNPyOS7s66xwhznK/Y9HGP
 2jngdnk9RzAjipg+/6oY6dY/Afstk/4w+rRhzI+S0JId5Wuokfnz9gDv0YHqkSfp06mD2gD6/dR
 kRmVncxUIKYg2dtuBWfEfCs+/zARFsIM/6EidCB7+zdS3dfCLd5KSL0Q5vZO33yGz+IVhe3e1su
 jMQxhGoHYVKDsfDy1b6zFEU9J5AgQuYUmYhS+hc3yF2X2Sx2X8pK8rfQi61EbH38xfPsFbgE5Pu
 ogLbY+ZGk6Mpag7RmMhDbfWglI6RCDBh+mAgzOVxOvaREhS72gukMZFr/S/9Osxe8e1Ow6XP9L6
 7LZSPwMh0rx44KXuvng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXyvtvjvPT3rkl
 ndnwGKNref639JKYJRWc4SvGjx3sxQjMNXEr5SCxpG6ZBzDX9Z1BeZeyPyAUG1OlM7j+coEL3xl
 2JAevgIFTIHeefkfGxvox1XTjQ4CpkY=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d6776 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=jk2iGotJ2Xi8wipvegsA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/30/26 11:37 AM, Stanislav Aleksandrov wrote:
> On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
>> Do we know if all of these revisions shipped in production?
> 
> 1. The vendor firmware has r00-r22 and r25 devicetree overlays.
>    The bootloader selects the highest one that is not above
>    the board id.
> 2. My headset was bought very early. Its board id is 24, so r22 is
>    selected.
> 3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
>    about half a year after the headset release.
> 
> So, I assume that only two versions of the headset were sold: the
> initial one with the Sony panels (rev22 overlay) and rev25 with the
> Samsung panels. I do not have a rev25 headset to confirm it.

OK then it indeed sounds like we should support both. Let's
split it up.

Konrad
