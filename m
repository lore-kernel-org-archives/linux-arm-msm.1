Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480232;
	b=S7UQH2COw+9/IltVWcfiYsn4OekaTOJCQcqW2Rn3IfP0GQAbYpMPOWlb1fXeh2z4SFQY
	 hWEQHBoyp/Zf+nXgmMOyPXlIfDyaqLLO71zfzkoArsx/p40WCJeBxwjMK+R3iQcdmKeO+
	 2q3etg9H613atCNmmWG9qWsV+urXgxdcAQVqQTmRNe22ZAGzTK3WO/dp2L4ZOyXEvnR28
	 Kd1G2WRB9E5NyvkRbqqOBBXIFaymdbBZaPbS0jyMSCn4oM4PvAJA+rubKQ19BkbxOyLKq
	 BH4nZ3+qYPgQ0x4CtQ31AVZ358dCxGXbV8Wb/3FQz0/ON7GE/NmBN/570TpEGTtj2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
	b=mvzl1uq71XWr9KWcM1wnVzDdOfF4bOVnMHv49/in39L4CxhQcG+7Td4tbkNt0zXK4zX/
	 1UL0hYk5iI4Fr2ZEQy2keoRHEdI8MFiGwvZuiyi2lv+lP262uxTLM0HfWw8adIMGLwxX/
	 on3pxsJtB6cGDaDZvkWvoZLKBVjAWtPFKmKcbl43fq/Yp/NnebPCJ9JJ/PaYROGAod4Z7
	 fyXumjRWh3haP00V3FJ4XPkIgdAPsWmoYQlaioRzEsLzyFs0fz1HQB3FGi8/HKY4aRP1l
	 VwLh7+FWorIiZK+2jbEgpO45b0gBz9iOTJbhuxrpRmcF5cQLtpNgoKYPQClw2M+IJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH8umOpC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQq97vTW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BB3606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BB3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH8umOpC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQq97vTW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkClX2579307
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:50:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=; b=DH8umOpChcArBSj5
	koT+vxRiabpi9ymgt8dNsWq7XZn5ESamtQDl2+YRVLyx4eznsm4tnEYI4lvwZ/N1
	a8fQKoW+HfqN3a3WXUe2d4aztB2FZ0wQG7VDTl2+bk0bxtsxSZLibksSBqv+wS7k
	cwHfVccpxiqjOuRLnIe93i8c2TTkIKpyP2J7+rxodZ+ZGQI0B7Ji0Z0hlhs7DzzH
	mmvFsiMJpHFNxr+muEFlzaWf7ptxvwWikHBAZlqYA2xaJM8xQWL2/mYEGXC6Yn6D
	5MvNtbnkuULLdA2NG/AzTFpf6jNf/OeBZ9eJey/GoEsUoPT7l53MRsyBReayk6fi
	hZSOuQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9wxuf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:50:30 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95275a70b81so1037062885a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798480230; x=1799085030; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
        b=kQq97vTWFVfZAMxDhq+37OLog2DZdRLoX4r+E+K4vyRqCJRbZrEiVnUpcjIyqwGO1M
         4P/1ClMMqWO7Ya6kiTf6Bz5V2ZeCC9t9IlrRC6/1Oid0b7GUgQiPLQTUiX7/Oh1JbhNz
         1G4NyBTAn2J8++TrJ6VNHh4Mt0DcFKJlZAnstVDmGGEEyLzmiR/TQuniYZI0yP+dya53
         9dJ/xCMHOcEx3tl5zK1ti4IwfQirnfjLj81ng2CCTwSdeJMT7/a6JccHaO1+e/Lbyl29
         EPe7ud9GpBDA9vpRxo6ICgf43Yin+GRrUg6sKN1gVBBaRDVxsWkVvaN0+yaY0/5UgX5c
         mnmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480230; x=1799085030;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
        b=QByK18RKEZuqL2PgaRXnmNSm6eH1vpvgXdH7FG+5Ex8DzqvBT8UBbVkcA9OJ/QDZJQ
         vN1tPFVx8cncY8k0+0ZnHVKbrmu5PbUPeKz45U6zb1doRQEWI9EcSNZCM0YpjRxg2T5d
         MwAa6BnSOa4PboQJrEMbZz+XRn1NRzTBuFifX1W4/QozJwvralRj+0JqajMF7kRl0w8W
         w97/56HVtq8/mTvhfiL8+By+OUNjhkBeIvcXD1QfzCkYeMgWba5v0r+ABgd2IWI0k8rM
         RES7EVLI7rAFzWdAmwITTRNABzV+P3FUgVJ+zn//QdkpXLhjyysaoGkU+s88Jwu083Yb
         xOQw==
X-Forwarded-Encrypted: i=1; AL+hErEF7XMfKw1ACdTLsHc7MX/HCxPyzMufz2QznAYm9cJ2ilYegy1eRig9HNi2cCyTRoIrISMpBVTKBu7d21x+@vger.kernel.org
X-Gm-Message-State: AB4q+uFLrWoU2JcQYfNzSMgLbBQGEqhM6Dw2VqzVmXa5tvEy9OiFW1Wf
	7/05O2FHRsbf3KiJDtdaVI32m7tqnqDGRMXATlCOvfMIdCLnu63sFx0VUx+Xo1zFBB4Wa/vm9RE
	SRH2RJJ02/jGBL75WTAxrXIZhrrMjn9pfEemzEDH44xGL7fymyCfo2ETg9hh6aopOgboF
X-Gm-Gg: AZFdTZfa54MFCUPhQ+EK+yM3jvMJm5bSZb3D48CkLY+rjP3lLpRDm2PKYZCLcH1wik9
	Gqaqhzj0/PqkawRPtajE7KAYkpPnQYnMe3FoaALnkZYOMuxc2M1/8Z2yyBNdrSxUtvd7JlDeaKO
	sd5yxw7TaiLx35oxzspzMXQvQdgoobimuG4DueMykUQxprCPnUJLDEnlsohyCRGXN/EIsw2aHZH
	CuFRNxM3OXbZlqcdXYAe8iye+kPTUn5GK4dTk3UGuZGeJAoAupLczijgpulLO2v/orsyLgo7DEP
	8i3L5GmxtLVc/75X/nRuVq5uo0s6hRAGRdV6asHHQUpDeGUi2U/CDbgVXx0uSjsk4/yM8wCDsH/
	41KWXbYp4URc/hUW1omkloxtAUJOgcW8ca3GbS0BexA3UnaaZIJMn7Hg8UXHImvERZ3iOnjpnRd
	EBELTmfP1MgwEzS2HISC/a9bKeUeXqIr3waYeMoGt2snB784gj+vUpgnPVP0rnH2zeRmuW5pUn
X-Received: by 2002:a05:620a:46a1:b0:953:ee28:6ef2 with SMTP id af79cd13be357-955a2924816mr3822359885a.34.1798480229794;
        Mon, 28 Dec 2026 09:50:29 -0800 (PST)
X-Received: by 2002:a05:620a:46a1:b0:953:ee28:6ef2 with SMTP id af79cd13be357-955a2924816mr3822353885a.34.1798480229263;
        Mon, 28 Dec 2026 09:50:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f8815ae7sm1125532e87.15.2026.12.28.09.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:50:28 -0800 (PST)
Date: Mon, 28 Dec 2026 19:50:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Jianping Li <jianping.li@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] misc: fastrpc: add UAPI flags for extended IOVA
 mapping
Message-ID: <neuqvai7mfapb2pjaq2wlimcoeeautvx54xbjqhcl72fo32krr@rkyfdnxu5dbg>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
 <azKT7rGR28l-BUPo@tern>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azKT7rGR28l-BUPo@tern>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b32a166 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=4DS3thZWZz4h6HPJQIMA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: SEp8eQmUuyOcCUl0xDQuNDB7tJG0Kt3P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfXxrV2IQeWHfkr
 at/yFRdy8P3zzJRJMUnZova00bZ3ZzSMZEG2NLpWctvoxsDVgF3Cs1zAy69gaubQ85Hi8RTeaRG
 GL8pZJukmCcns4HTSxfH/aD0DoA+Xb4siLmzZHwLwP+JbQWympYMNMKvWt03MC4E7SupSoj9wYL
 bS25dgdzPqfVfFpLBfjg6uP4yEajfrbTQiEfHdBSQYVrzvlsccZGTwE1LVBKM4ySMicrCC/eChP
 eLiywImgWLYQD4mNesUDPRL1+PdGakaYLsJl1cB7OJhPcFFaDTd6lV75G+RHHjlSwvD2SjtQur9
 tByJHt0UlicoXLBPI2+gKln4TcCF0XT91dW6sX4hZHTYxSC/tVnvpk+5ESo5MnToQtJ1j3o/GI2
 8tGYULkpyFMYYE9rg+x0iXeXN9i72kfkAUZLY/0zYaMl6L+vGT1YSUP6WGBDKf5LQIF7kZLedos
 4yTOpqnLFwlMdyr/9bQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfXy59B4qdEIw6W
 TOf865w3Iv9/kQkjsJelZJl3oVrYXaWTikMVmeTk7Brpq0W+LxhB0hUk+8boNunUxUFo27vvUyP
 5R4e/qypMke+prNcR9XQZcei/wCQI5A=
X-Proofpoint-GUID: SEp8eQmUuyOcCUl0xDQuNDB7tJG0Kt3P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280070

On Mon, Dec 28, 2026 at 05:53:02PM +0100, Loïc Minier wrote:
> Hi Vinayak,
> 
> On Wed, Oct 07, 2026 at 05:07:51PM +0530, Vinayak Katoch wrote:
> [...]
> > --- a/drivers/misc/fastrpc.c
> > +++ b/drivers/misc/fastrpc.c
> [...]
> > @@ -252,6 +257,7 @@ struct fastrpc_map {
> >  	u64 len;
> >  	u64 raddr;
> >  	u32 attr;
> > +	u32 flags;
> [...]
> 
> While rebasing this series on v7.4, I hit a conflict between this patch
> and f116b7202308 ("misc: fastrpc: avoid duplicate DMA mappings in
> fastrpc_create_maps()"), which was merged after you posted v2.
> 
> Both add a "flags" field to struct fastrpc_map, but with different
> meanings: v7.4 uses it for the internal FASTRPC_MAP_DMA_HANDLE flag,
> while this patch stores the flags from userspace in it and compares
> them when looking up an existing map. The two uses need to be kept
> apart, otherwise the comparison defeats the fix in f116b7202308, and
> userspace could set the internal flag.
> 
> For my rebase, I made the lookup only compare whether the maps are
> regular or extended, and only stored the two new extended flags from
> userspace. This is only build-tested, but I can share the patch if it
> helps for v3.

I think the current issue is the DT description. This series invents the
addresses just to fulfill what kernel / schema assumes to be required.

-- 
With best wishes
Dmitry
