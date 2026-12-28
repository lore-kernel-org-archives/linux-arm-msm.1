Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480613;
	b=Ak+G1OvqYXfLxPFD1CJnXbg+LMVAsvCxnf0KxSm4yyQN7IDZY9zl/qN4UaqbkN/BDvPu
	 hXurM+6an6+/Wj0Q26Ou/IlcTPkteXOc632T/Ze9Cr6jeJf/DWXtFB4VkM69WjczS+rHQ
	 URmTGJfCchnH9uNiUImPRWzlMECTAe6XJ0Aky6LISobmNElyoVQKeb+i3lq6AmTbQcrk1
	 IUmmT9UVLHFxPCYd00crhikANdLyLxMWb1oAysdjpSJAtK+wxss1rBydja3ZbqpzAdFhq
	 BkeB7me5ppEdKRjYJkSZh9lou36dfq8miPiw3NlgsLkcRUhh1Rt4n9ciAYjYZN+btAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480613;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zI7/0avjpLfjDtqEugw48oJYacSZNGa91EIeGOt1+4o=;
	b=tHaHTvTkbvSu7Q1WVMvKirLp0TFmSG3ubJGPAwRnAdXB3xs7VUAsgeZBz5TKQ5aXf+d0
	 IWSd4HIXURkhNwZw9260QiKXmrmcCObP8pWIFXY15elVwJCJuUhDaswvPpm0b3RBgaZWY
	 4n30zM0ImdEsSUegpyIJNEC3QCvPkalT1HSn47inNEJg1uPigQ1PSP4zrMtgqqQ/R0hV6
	 igma4hsPzen0+XUKt1dHWR7lT0sBzqvE+j19hMVLE12QqYMdIWmDZ+PTPbEzbR5snL91P
	 YmV/OvrcTlm8mrHQhQTyBsciE4A1JIrN7uEc+DKEiX6BWfLLSPd76wiwtlQw8jOF9lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l368dA/4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BMODf/oO";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED68B606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED68B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l368dA/4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMODf/oO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkK8F344005
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:56:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zI7/0avjpLfjDtqEugw48oJY
	acSZNGa91EIeGOt1+4o=; b=l368dA/4sDICaqnhMFPWmV2j9qW5sRLj0mPg2u6T
	COyHj6ytVzpCVA8F2rGlb1DH1qukC6Xhzzcu6rEtXZ/55STb1OTCD1SKJlksu2hI
	HhTelVh4sXxwKoEue+K2FTWpYFNd3O5RbA2j6n1qd1GWUws/V0PsijjKflOnCD5b
	x7Ie042YnzvvZI7QEdUjr/FrjpORgDLRDSMgmjP0IlBJ+RH0tXXFC5S1lvN30DlU
	+Co4ehTMrCjlOLcP5sCT7eO1d89ZNMX+5kP55NR2uPKY7CREBVgkRWHy+n6Osx2j
	ooqs149odfyjaT839LFQoaEaiHZBb3OF+tI1gASbUey/rA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junves8mv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:56:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so237610785a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798480611; x=1799085411; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zI7/0avjpLfjDtqEugw48oJYacSZNGa91EIeGOt1+4o=;
        b=BMODf/oOpBMKU9B1/macTxlkxad1g7iX6QBP8FlDCpr+ZyOe9GWsAGmsEh8KHt4p9+
         +Nv+jT4lcN0FiSnnkP9A5smPoMjReg40ZkBxO2uAWdgak4/kZZHxNuWeQ6UBMH+IXULy
         FqeIT8p/F/xZCnI6owBhCmfKMF0BF0t10rX+mLi4BK8qxbEMyH6QKXC3oDlXtYmDl7T3
         7ZkkVI+CnsnHbth4U4fHUOnMkBlEKX0UsVUVjiqXi6zIRCnNv02uZ3fZF4d2qzPPfj7f
         4gkDqQAYHZkcH/al7ERoKtK9oQefgCP0TIY4pVQpRjnW3ieNA3UZXQAhfK2/MOf+6Ahw
         vdig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480611; x=1799085411;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zI7/0avjpLfjDtqEugw48oJYacSZNGa91EIeGOt1+4o=;
        b=M7kFhA5R/jZL6aeswjfz23ZRmmhTjzLmDb5G8jegj+uXdVLeais5snOII+g0H7AXEj
         EEArYpv3CjKiEgAn/tN1mozpY0Q9IkKVTlLtlsepd5ms+UrTudHZH7prMudu30CEYkcO
         mpCauuTOhZPJOFyPD/irdZgXuXyiDielcGPkEF5MyAqnRtiY2memha+p9LkiWRuAZuLB
         TGJxZWohW0FNEVzRESQhbr+lqinv4zFVGPy1XJHKuZjBYL5S5W4Z6sXZ9Z5G9NAqvVgw
         96YgS3AbtZxELpuHAcCuGNNBe/wxoMFJXHMJobGk0a+uI1bMlm/CSi08eIsCj9GYPA3l
         oM2A==
X-Forwarded-Encrypted: i=1; AL+hErEDHQ97Pg72La3R1ZBNC07xmjcjNmNdS2syqoL4COaPT0NL40z7rv+2V9obNDMLRgH79oyCleral3+l2G7U@vger.kernel.org
X-Gm-Message-State: AB4q+uGs9zGJiBN+qG0h8alGXavZXLfcXLGIXBEML5SiXxnMmkpyYf/e
	C3RtgxF4eEAIFIp7A8cPCVU/eeKEux3fBwwlSImtLgowXrjez1R0jcYPNP1amr37zFXO1OXNGzg
	zufJqVdMjnHzjYESq0pDz15LwshG0VI+rjmbZlFBy50pEsXWCd2CGjFaFuiWdyd86H0so
X-Gm-Gg: AZFdTZcId5a7bUA+ASMvu9Gx8mKiHl5rHr1edmQqDPgwf0H3vxz7GPF/vUxDOYJ+ZXC
	peNKuGlTDu5ir/0jqitKrm77AHGFmdEEpgk7CBxTRFvAuD/nrJztr7aTdayNZIwt8svdiX9rZXD
	ZuN+41/QkWd6/8JXZ9ip8zg0kWxWa6JSyg7f+DCnn+RjpcdVki1UAbdLmHQiyn8hmEYLOMxeaRJ
	XH30Vwi/90ZmqdkbBuEvwxa4sux3jtMli5FGjdbnwE5BT2EO+5FYRMan8mgIlCNqo5REabUzOeC
	6lRs0tpQOQm/XFpZ43w8jlWTwY/b3ms7YJgTAFAb3CdYCu4cu++mymrBOFJxjDFjDauR9IEiThi
	z7rnlwTPwZxuwfTPqIrCPTWzyDXENS4mvkv6UXbfq8atXARnkdw07CZgbxW/VHNuju8ajS9FtHY
	vn3Lb1G8VWOmDdiIi9HBMvOvv3uIugug/9pk5P42EfZnH7ZtFNrePnVLy15W37UHh8u/5VHfrF
X-Received: by 2002:a05:620a:2688:b0:94d:9170:ab5 with SMTP id af79cd13be357-9562c6cca07mr4054187485a.64.1798480611144;
        Mon, 28 Dec 2026 09:56:51 -0800 (PST)
X-Received: by 2002:a05:620a:2688:b0:94d:9170:ab5 with SMTP id af79cd13be357-9562c6cca07mr4054183685a.64.1798480610593;
        Mon, 28 Dec 2026 09:56:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c51c15dba7sm36994431fa.9.2026.12.28.09.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:56:49 -0800 (PST)
Date: Mon, 28 Dec 2026 19:56:46 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: River Zhou <riverzhou2000@163.com>
Cc: dmitry.torokhov@gmail.com, hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
        sakari.ailus@linux.intel.com, i@seaslug.moe,
        gregkh@linuxfoundation.org, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/9] input: touchscreen: nt36523: always re-upload
 firmware on
Message-ID: <rwqgsq2zyqtnk3ij5hkvjaguvdbsw3vbhdkuc4g77fum7setiq@puvsz4m4ic7p>
References: <river-v2-07-input-cover-20261228@163.com>
 <20261228162012.6506-1-riverzhou2000@163.com>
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
In-Reply-To: <20261228162012.6506-1-riverzhou2000@163.com>
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b32a2e4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=Byx-y9mGAAAA:8
 a=QacANNmYWxhPPeJ2saIA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: QnUinDSNuea--CrCOYDXd_kTYCjDM6AN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX+hy8BbOsEI6E
 W8o0G9ofDGfM9fUzeu25/q/O+Jmqx1rRRL3y8hR7qNSOaxEkKhopObJYYAn7D7dGnZ6MimfypxU
 Mtd+y2kZ5c55697U7WyWtJn7l98z9xKCePU9Na+ikDIyjOp+Q7ufWV4I0OurjmALW1o0XqvJvrF
 paanjh5KPbis6f21L0kwWI5gc+xkN2zfGRU+KnXSNaoybg2blsjOLbOIQ71yVK6fvg9QydeQgCC
 S6m8shT5HjU9PLEH4h7+rR4+CAMHODBMpH+eoLGVdypuuDgQFj7pXKNWp9zlvA4uAHqWn7isLO3
 OtQzj27NHKEdFI/YByn7Nd/AxWbuCTaCTYO5S2pEITAQO+vgS9/T6VkK9rTUDBRqSpK8F/0z8hO
 xrzqXJk8Zy0c7kxU3QNgDbNmxugrHvaVCN2+TFi/yQ7/2VlPxdR3t5eAe6gxxBRj4xcDhSAMRM2
 ejqp0q6h/oJKbhhtb2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX7sW//uDKzcbb
 XRmNHcChJPrhvuYhhWmZhGYOJJ9z/NTW82uu5q49vqrsVGBJHG5DipFNvYSR6sRg7ZXQCPkoRTv
 7IJkpwIkDfNnO+Pau5tfQ7nUlKqf3Sg=
X-Proofpoint-ORIG-GUID: QnUinDSNuea--CrCOYDXd_kTYCjDM6AN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280070

On Tue, Dec 29, 2026 at 12:20:12AM +0800, River Zhou wrote:
> Signed-off-by: River Zhou <riverzhou2000@163.com>
> 
> ---
>  drivers/input/touchscreen/nt36523/nt36xxx.c | 32 ++-------------------
>  1 file changed, 3 insertions(+), 29 deletions(-)

Please always write commit messages when sending patches upstream (yes,
even the RFCs).

-- 
With best wishes
Dmitry
