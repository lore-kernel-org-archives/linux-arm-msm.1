Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253743;
	b=QrpGrrFm9W+GuqQA00NT6uPnVQpbgABKANHiphABqxTFKbeX1vV4+mSN0Av3lzBgv40M
	 rvPtpPz31qAITFY0q6EyTs7LXAFBTS6ZB8i+8F/xMZNxzz7+/s0ZKnrvfk9982HCjenem
	 VxgwO4In2DKbjS64bcJEaRHqPhqkK9RApWEHGtWdf3Dj8s6ECZJbrTRmwRz1t1NNs1igj
	 4XHnO/leVEmfnZxWK0eC8ShxFoKxmI8UMbYUwfYbY4u8GZCBJ42vLVrxqtrgwpbYgwvap
	 r/VRnueibNzrH2+mnXMdInz8eDAnmRTpzspcqIvbTOcHkKWtcFZCGtxYy1BrhVDHQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
	b=a72oiAuS8Fe7zIxlqrT6qSqJgd00nMHhC0okeYJDpObQcqmWrGpbCcavKHOhcnOFMS2X
	 qFkNYkuWfKf4L/9x/nZ2ceF2gSzLSQ+EBIlcGndJE6KRRLaG5fRuDIRj+1fhR0rTsrQyy
	 /lv6pfjS/WiuhVjRf3JzENEXQfwLOIPOPnBNiHP2dgwFLHUda+U0DMYaTsrAbRVA+SWge
	 CWLruwsh4EXnKa4jsuiiZ+AYV1y2DC9OioeUdIC0ht7WK0KcbzUDiI143OOYIbQnE3V6b
	 Djk6Q1JPkBRusonvJvInNK5jp/CgIwO+A0jza8/rx+l6fYFF6rvOG2e3X27k800w8Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n03gkNM9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQCCB2MU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C5B606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n03gkNM9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQCCB2MU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKT91197372
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:09:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XTAJHy/O2WZ97w2OfqZ8YHH4
	sWvI+us5zvNDKe5p58k=; b=n03gkNM9jJ+RN2MxJQguVed1o5tEKwJws0vXFAo/
	+A+2yBHaWgOMc7ppqLAy7jSD6yG5P7vfdXcnhC+mRqRV/fG51yf1Q4AumWldzW9j
	/WN/AhT++ZAdSMoU9igWivcQ9Rp4fw9mgwcGQcyGJPPLsTWDo1h5scttLQOXCHj1
	xrhekGLL64gaL0Yet5UQe8dHNWQyMOHdy7Tqmiltpu/jcsEMZtRLwXuaLWkW65yA
	uCLEKwXX4EMxsDryk9Y/j02zcF7clJHUT4vMUbkkbEkMqM20B3jpD/1lMpdUZ6dp
	xvCh0a74gBJSDuPL9+lWF6EONyl8HpXUtH6bn1L7LG4+ug==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8dng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:09:01 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso2805572241.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253741; x=1797858541; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
        b=iQCCB2MUZVOTo9G7aDUL3K/HoteIizdv04+wr0SVvZZCi2lAlFd3T/2aZqrg6x2zbt
         DvcQlCVXXSeQifNub8Jf2hiMKHN2EXaHrEAeDnvekhVbjQn4CNVRphJgoWgw1M8F5Tz6
         jxS1TCiFxwLDnYOUVLx7f0Hs60PUNvNXcrNNtIdDmraCpRMrM9wS+rEV7o6wnzkn/mig
         gr9b1JGVtuf9NC3r5xLqv+zyvhvNchZuLAqXAnOkoZeD8iXvrYr3/VG8nLA3Jzw01ICc
         Qc6QWi4j1StO6b3WJa+q0Fkb746McEg/6XRSqtfVmy7aMrILxevIvvYXomdPXgvHlJ9d
         Hgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253741; x=1797858541;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
        b=hGtRdFVSDX9ZSOmh/KZiFZ1tHAPCFk+U6SZ/eonhtsRJrvce0HFoVNSJTaX2tgXiF6
         kqWxRXcpFavuktv7WXVBqiPnVIUFVSeCwAOuBSvLejhga39Gf+WA+bDwfooE3lxeT9tR
         NogSsu4wxlDTZMH9Dn7r7qYLV7v4K1tmPf9MVLyZAXwSlnZ2+bnZ6O+GXCcFqlEiysyq
         7V9JlXs8/vCTa7RAivvHO0KksjLSddEiLjqHM9vkeTYqE+CBxvTPPwc+b3dVp1ptHRwH
         /+oXfQOQgCuYFGhHFiA3Z6q1Tgnr6ah/sPDTWztgDs+wvAcr87QkDmELoYmVFsjNE0Fc
         FzYA==
X-Forwarded-Encrypted: i=1; AL+hErEYDRYEzC816nAGW0IkgxyRJKYkLV8jQFFL5fuO7Ut0+yOaPXTxB2O1YcNsyXVObhObpGtQTnECmfLdnxat@vger.kernel.org
X-Gm-Message-State: AB4q+uEtJv9mPiWEHIy0d7hAC/cjByVCZ6LJOlGkB1Iqh8Ay+4p16M43
	FwkUnP1+DymjUPk0KN4Plx7r9yfuEMZUHs0RYl8bGf6hBv4M4Tx8OEG9Zdv7sIAATH9NpEzPqfA
	Z/T+aadQPTHSH3jbjDaSriQlm6VPOplRgCRq1WvjWNBddK7RcPbIMDCgDiKtK/BgFZomVAQ/2aG
	dG
X-Gm-Gg: AZFdTZf+lZ+cD1WnXt9RlKzJ2Q4ySH/ndLvJJx0MYOxK9XuoRCqCMp9qPNW+HhWgV/d
	FFHX9bBBXrQXmTDs0mFLnNMH217g/JVnQLWnDtpMfrXHZtcsHi0acX+VAWTF5vqJ9mcO7rn/5IP
	71kQYVpbfxjHP813+ww5dh7bnPkp4YJGNYFB7ISifxuuauAKkUap8tzIziQe+ugF9hKpV+o23j6
	r51ny7QoNMlcJ77PWp0ZG3owOuI4EFR9Xt4dOwC4+vxxdeNMoX2wNrD4FUirdkyDRllrBg4fEJ9
	Jjz0exlLsxHOY+ZxZlb17Yu9HKx1Us/7jwxoD34vpNZieqekYMLmNoeEMuBF7Kd0ksIWw3sdAsP
	TYVGI65p/prfyq1quFJLEjL22CI9HLKkAYoGb4TP1vtQGpdKxvVC3wIie58qFlEXXOPvBQ/7s
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr3383127137.23.1797253740687;
        Mon, 14 Dec 2026 05:09:00 -0800 (PST)
X-Received: by 2002:a05:6102:6c7:b0:7cc:226a:f977 with SMTP id ada2fe7eead31-7db8e1b9cd6mr3280236137.36.1797253284539;
        Mon, 14 Dec 2026 05:01:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm260469425e9.10.2026.12.14.05.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:01:23 -0800 (PST)
Date: Mon, 14 Dec 2026 15:01:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX+leHlHyobW0U
 a/abNfD9Je6ltuY7M/Ku8diaaREkJAXMMFlZGZx7SxiJ39dWAIA8P1UZGhYcrJr4K/Idp0nJ8tE
 3j63klOfaqxjPj9Cco7VXH96kRUlUyq15N/Oh7f1VSWE4exn1zyrpOw81t2ncio7Xa52mKgtW7n
 dyKdYVHsxv9AhzmkN+XfJ8Mm6vVb6OoG+UsCnRKN3UJan6RqpDXnL8Mp+l8aJQJzdbsgc5RV7zv
 w/Js0Sf+Q34bop9I+HFVicox5s8A010r6H04BAgoPA5Is/1D3tO/93FxEW+DgcE+gNmq/WMgcnV
 VhOLie25SDmqkgcnRCAvkQVIYtalF+ajUpl9ab/G3O/26/dd1w4X+SWTfSWD5TAzULA+ZErm0y6
 lN4RxH0Shk7W9fs1WNx1CGLGJfmvlAh6L+YQeFOHU5O/lK1i2K0BeircS1q0hJcH351/XG8pyao
 mPCQt1z3BJDivzWgU9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX8ifEDwsQ/LIr
 lW0dHqTprnjG5gbQjgRIM2IhkLfu9gmPP3bdajz8eVCl8XsamNf8nxCTuL9tuOLY4EE+D1ybP77
 +GV9Xniff291FmOv5Gi+sonkBbBHUWw=
X-Proofpoint-ORIG-GUID: aN4zDNESpCtZo0pm8qOV317ATs9PX9DH
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fea6d cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FgQED-ao8xzG4Paq8bEA:9 a=CjuIK1q_8ugA:10 a=7jBqKnKQzRwA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: aN4zDNESpCtZo0pm8qOV317ATs9PX9DH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

On 26-12-14 15:17:06, Yuanjie Yang wrote:
> Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
> with the panel ID CHR 0x408c, to the list of known eDP panels so that it
> gets the generic delays instead of the conservative defaults.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

Append the EDID to the commit message, like the latest commits.
