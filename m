Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905073;
	b=5OKfywhOwe8WnTintVkX5iDsvARPSdsX5Lmprdtg5Rxe3TE00oC8d+TneDAiVJjN3Ne2
	 5A449tuDFkWSD16cginrXWWUZDhON+W4JCX89ZbKWeBGPuKQtNkcISsdUaGAWtmZChE28
	 44LVoK9oBqLoK8VAK5yrqNsRdzc8cUPZUxLjpUa6CsmIzWDghivOHM4pTUbbm3fI37KiD
	 8AtQUkW3WTvUc9yknVnRtj2GxVTYlgthlEulmeISfu/lCscqV3xC8sk+0i5GUDQLopU5d
	 nzBTj+mlwNwGqDH93f+HFSU++UK1zDZlQPcpPqCXhl5Z9O1DffSFXKIem3UY/RhGO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/M+IB9AJKxqnJwq6xHiEXRxgE28+VwDrWLYFTSVmyw0=;
	b=Hjj7niHvOZeQqQU58/861wOi58UeSk+yneNwPlJcytioxgshfVv+9Jk8nRdKwg72NpqL
	 T6b9ONfWMt+8oBPsdtBa02BfnRcZscB0S/O+5fdhXT33ZU37VJZXHovy9OwCXwEkLTi53
	 PbiQFr/bUacp63/IDwubwrLe2aL1HN6+/s2QS3qnuI9zXm/l0yvaV8MirrfTaNN7NoAHL
	 fcYSxZ6ZurQVH2rZKmT0klMUy+TrOsXYRnOpAltpNDH3ZlZDrAH6RqWf+xdaxcFzsiYSS
	 jkbSmYMXI9peBXl738Us/VUuaJvjvADPA9r54u55SmsphY3RKUzWHdhGkERzQeMwg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lprax5Cu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PoEp+xqw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E9F606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lprax5Cu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PoEp+xqw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SGkL3900706
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=/M+IB9AJKxqnJwq6xHiEXRxg
	E28+VwDrWLYFTSVmyw0=; b=Lprax5CuU8+IVSgjwAca/uYprPAxj/2h0QQsvZNC
	ymePbrtPVZzLJDaAiarFaA9Die37z6BbXhL7qdJvg4L+ivjgU12lqBsx/kDrA7Bo
	HEzhiyqC2bSeaCzCp1D0wvmdw0ALZkAHv1q82YSlLsAOVJq+PZG+nQJ5MZTWYGto
	aETVoFDwTAocav8IPZSi0NAbpvHOR2FQUPH+43TNLB/NtOjoQ+vVFfzI0YWdDIZB
	7LKYXs6n9SA4HhCjNnOTAchSIaxTl/CeKKYVDdpSLVGbXmHluW029OtmpUSFeNTE
	kz33Yo8Fo+Hn5VPdAHR1OPF/Hu3318MsUAQE0vctgqtykQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjh2mp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:17:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e498d47efso10469621cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905071; x=1797509871; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/M+IB9AJKxqnJwq6xHiEXRxgE28+VwDrWLYFTSVmyw0=;
        b=PoEp+xqwJtA4a/M8XLxaTh/Q79tt7Y75AHPFoun1YEgWRYcigO+X5EYkjVfD/Q6ENH
         jlfMhGez38aVzavD8/fO7+uQZYqH/gQ+4Up+SAITzcnhDkIsCphsRIFqcs2dPp5PSC4G
         mET83TAg2kj+GY/NySRLMFjk1VRpfKi0YIo5vBC/m9AmvZvi1oTxzCSS3fIyELSs2DLr
         xfdVjJ/liL2WT+tkUY8nx+wpMZDwq0IDo2Q4DlqAHtTW8Oe6029u/NwACjr2GBWCh1Wk
         nDJSXLV50FSBp4H5brX1c0befHAuOB8Qrzx0H0WIDOHBG2gSus8FsjSNqJwJFuc46ySP
         mUag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905071; x=1797509871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/M+IB9AJKxqnJwq6xHiEXRxgE28+VwDrWLYFTSVmyw0=;
        b=K3Wf+z/wt+C/KOvHZMyyyqzorTDn8rj6jkyXqJEcK+Ynqz2OIlZqlHlCl8P4RKklWJ
         aIx3sNLikjP7miO3mhHO3s3oKt6Eonu/pqURF1hZ3NQXoeuQnJKSCkvhwX2e5cEuIXhB
         UWrqekdJoIyUvcD+ykTkqBuOByoWUc3Mwb890lCCpn5YFqHhpUXlMwihPvc6vuEj0fTV
         io/iTPlN8N7lH/0GT8YmbTpdul16ckVUpHs40Vj+IVkJJFOl3SywzVpo6o4te41cffQR
         nolVK/hDgRP79DFwOKe35O+v196Y5Zl3URVbRbt/aGwl50HfLqAwf9OpL79qWVeZ2TyT
         hfqg==
X-Forwarded-Encrypted: i=1; AL+hErH9Z7xiqmy7w1f+2LMt1RlePud/PPtcD/ZPIfE6qKWsQibwv6wSx5JebgNuqNngozQPjCVgA6T3R3qu33+B@vger.kernel.org
X-Gm-Message-State: APuU4Z8k0NBB2c7cW9P8qwoJjDK7PSmbYJD+kADSzZnMfZqIgaru2uuH
	kjJVqRxdSJwhGjitGXOs5dxwLh/OartMS/NIexJXg5sCbou41sG2wvAyMie+GpSk+iZ8WLnzYTH
	YT8hvrdhZvWJc7sVKrepWShEv5y6eTs0pKplStXT4HE/Aw0L+nTSjvllYfK9gPy5O9Dmn
X-Gm-Gg: AZFdTZfpnrVW+AIHoAp7UWKPr6QZyUOv5RN1SGKjV29CHo55BVuvtV4ILgiAO3pCo3t
	fw5Lwv+G3hhEEKrKvu4Yq7pbFrMnT053+qZ12T2oGr1s0mCKj1V4MRxy843P1I++BGNTWt10c7V
	HN0R1WcAc/MlULfTa6R1pmpTCB5SPYFcA4NIH0nwm5kC8nBnL2WgecKQytsPyyqY9SGhqi/bqma
	0pgJajm9TtROmX+vLan1MGaZZL3yUEwHzZDN+5K+/J04gxwQyWtmmUan99mwmCOrM+34n9Nh8dm
	blNNmwjC6T8MJclY62QuszjJXm61StT+dnOmWYin1/HVy/5hUcDE/abpo4oWSrWVfOkQbzjt8KC
	JtutgBjCALYYWZ4BfQYyhIc9Wnyw0owGmK5b7O4Ovgd54Tqh8PGgWJdv/s6fDSNWQS8DmMudvrJ
	GmzNpY4DAxQ8+4RRZ9hpdcKgqpENuFMso0eTR0IcQ94FB5rJEh1WDVO6R2rWRQcw==
X-Received: by 2002:a05:622a:1ba1:b0:55d:3721:873c with SMTP id d75a77b69052e-55e7da312demr80005141cf.34.1796905070547;
        Thu, 10 Dec 2026 04:17:50 -0800 (PST)
X-Received: by 2002:a05:622a:1ba1:b0:55d:3721:873c with SMTP id d75a77b69052e-55e7da312demr80004781cf.34.1796905070080;
        Thu, 10 Dec 2026 04:17:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743accsm10537651fa.5.2026.12.10.04.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:17:48 -0800 (PST)
Date: Thu, 10 Dec 2026 14:17:46 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-firmware@kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] qcom: add audioreach tplg for Lenovo Legion Y700 Gen4
 (TB322FC)
Message-ID: <ati2wpebhaxwo3p3a7gwmhyflj62oblhalcqc3wtqr5unq3vru@m5ydtynk7ihh>
References: <20261209015542.2776979-1-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261209015542.2776979-1-xiaqinghuan@mail.ustc.edu.cn>
X-Proofpoint-GUID: lfT4bElS7_vaSmEMrAibemMhONQQbESf
X-Proofpoint-ORIG-GUID: lfT4bElS7_vaSmEMrAibemMhONQQbESf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX0MBp8CxCnolB
 1e7lLgqPfPGZtH4/a1wXzYkDASWjQoJUuSpqtaywbxj2lokljW7IgVqOUntH1T/YDGa2HIMgmLc
 v2Q29PFpZBJEh7QjqXyC/X4nWEr9YJs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX+/W6Bn/txupx
 U3BHN6ANAQt7hz1u50Thz3s4AGrCttnFMd9FatNSKWyI6JGZNw8Bq4jfEeH8malPLsezYVudpMR
 ozSyMLvQBX7Og9h5MfUunOY+vqdyG4sFHjbNmjwJdfhYvZqS6NjHllCNHHK6j4QS1PbUYUkGD3F
 1Njj8MKI6s/CgGe9Mk5j5MLUpE3Lj0TfS+NWGOX+pAKFUKTDOwqKfg8CWLsC3VC/qM/gdp3athk
 lB/tO9STmQ0XfmlmWXlMebII2M6X6me3RXqTwQxslh5Fct7JQodPbBm4hzzeZLTsxrJqxlgyff8
 6ZOnk80GOQllM434Tj5SKPUXLNMg5+Hdcgc+iFotWapIgVbj5XaQ14iXiJwThJdoDiH3HidKwBa
 6UKF8UAvyvwJGyRI5ZP+h6LP7GlhAn1wLzlgupICIMKcl9jWfD4OmfDRbDhYNty/8F8R0XB/v+9
 8c/2BnqXUhv9vbaZc9w==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a986f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=5vAMTJ-ci9Z6ynacDPsA:9
 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100048

On Wed, Dec 09, 2026 at 09:55:42AM +0800, Qianhui Xu wrote:
> Built from linux-msm/audioreach-topology at
> 993a17dcb672357998a463a73f120064d6c74f4f, the last upstream commit
> that reproduces this binary byte for byte with m4 + alsatplg.

Please submit the pull request to the audioreach-topology itself,
otherwise this topology file can get out-of-sync very easy. Maintainers
of that repo will provide an update to the linux-firmware on the next
release.


-- 
With best wishes
Dmitry
