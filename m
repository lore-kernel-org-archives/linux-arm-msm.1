Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564519;
	b=MqKLwU9TUPYeVxOBGN43mu7/o/s99If52b9xbdnTyx5ohUcr3AESrOJW8BaiWeUXAfbW
	 U57mSktCk1X21+ku9RRmYWKBrLDBTskjCw31NYrRmITqX83aeZnXDQ4n25C08072byz+B
	 eKIcp9uJwXkYGn5Xex/Otcse0FgMOdjwlfBrqDcqxqJGjM7X5dp+9rC4l4FC2UPLXwjra
	 Yrft7HmwSYh75TvmyOUkSi+CTO9nFFvKY5DNKJDZ7LFThiw4SKSpNdtLSC8uhwYJbwScb
	 TYXXo8hbejAZ9J2UUVEbyDxnPJNW4ym4uhj7amHGM6k8JITVAkRX5L/uIGsLum3IW8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=;
	b=av2xQM30sWUgA2ygGIiTwjXgtrPk6Sy2xX8jZcw4mHpzRxS+EkJ8Q9W2bqN5sV4V7tHA
	 ef2HPTq0EL+8B/zg1mFZtLrcWehRTYKn2ueS1CBnb65H2mXsvgMfrowuuIxgl+wNtFeCZ
	 KDoghQ8z78TY/0m39xsZ5CdFSAsBrOFIJCy+qyv0bQug8J0ExbHIlf5q8TTF0cGBATqhM
	 w4kl/VHIk2WZHGptjmY1jhzEGtflCfUUaSRqhzP+JPHMYrN8u+nHEmzN47as04mSi58p+
	 zhPWu/M7GASCkEDNA2LacR0deri4KwiiP9o60Fi6KUUwP8c5IYbh0lxj33q9rI5WhEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhozkfoP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TED2BCj+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025C8606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 025C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhozkfoP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TED2BCj+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu4xr811151
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=; b=nhozkfoPYrhjO2R+
	J8jMUnuYzP+5OtRXutRJvFagRnK5h7ly6wYxljutilk1LZb89aLwqdqv/UUXTPXf
	GbFZ10+dmzUPivYZHQ3WN1lXBec82MFq0GbihWcYpOUpqKfeqHSxvk2cwZXOXZjC
	TXSYD1ccotdnAcDLZRE97kB95NVwnn82MFoMIpK1MRxr4lTlXg6woEfRdMxO3CkD
	mQh++1cpOWUBdRZ/VptKJ686LlUaAYgMh3ivKCIHGBbpW2r6eBQ8aerTivP1gmD4
	xH0EdDUrO0CIgp9nB3j/mCcA/00W70/R59zVJ2uoGhOFrX3aMOPiFAeYI7+30oH6
	1HbTtg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6awf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:28:37 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso15859285ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:28:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564517; cv=none;
        d=google.com; s=arc-20260327;
        b=k1u1qH3kKUBinmmTmQpWsFbaaJtjw4iJB3JEZBOxszLQJYkmXmdgmVm+Kk+J7MSDEK
         QGpIpmT0/7dpmvUkbI21UzZHGhLhyITN5TAVDlZBHxsy2K71Gy3GteaMNOKT/HOAgZ/6
         3a3aSWF+1wZ5cPFbpX75hoDh6bgfLNsnihI3lNrCGSDtMdEcyIpQzUR2zum2Yq/MlsNq
         qydlCIsTqe3oCAOmb6jW0ux/eQObHHt3Og4QWG8jZW52HkHA9IGTYxAunsD1J658BpzK
         lrWIsNRQZEX1zmS+TNykvpLHsFOw8M+/Pk1gzC+PhHx0RP0++V875lTN1epLncG7jfVO
         hTRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=;
        fh=WuiRNxVqC1EInAQXvtj5ex+2fmHw8B+Ra/nOhBwU0R8=;
        b=Ki/phIy0jnYsRL3TTQUcwQ944kTh0MhbX7RighwZeONkuoUoij2uJKDO00OruX+dn/
         wtuIhUEHH0Sk4oJqK4RnsTJaxA/1im31oD3qmAj3SmGChh5VnX3BGSQ61DcICx3UYxUO
         7NZacqGW6JiKfmrM8fYDmjkt9IZAeQNKFCb2SyTT66G8xUTJvJ+lK5NEgJGo9IQvIPTk
         dUpwvO0YPPhPEou2N0RgavscwKSKiUKV/laoPyFocvfvpx2+VAv1FicoaDqe3Z0pnzaG
         rxIOXR1YPR5v8MkFAspkmeJFvZooftEEF62sN1GO++YFuSaZNJ5g9uq9D5roh5edOlUB
         yuWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797564517; x=1798169317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=;
        b=TED2BCj++xPoHhSDhEoRLS9W5bKgYuajyoCka0hDjRvOOS4zN2kGuSgopXNmxWD05z
         rcnNAldVD6VKKA24PjPOw+Fn/7TY3oIw6WKpOLHZowK85clSO4x9MvEeVBN/sfU5Wl0R
         i9Ir8iPehDUwh7RF9HtD3c2McZELhO6JCyDJo7/5RPYnLYeHoSM/pX0n8ivkibzvGsLw
         v48FgCZtpTE59MFMTctGvxXR/vMaLxkB1TU5v4au2Ct3arylp8o2IJigTbr/No108kyl
         25aNJQqU93JvoS3ULceqfjX8OKhlzjUXQVR8L/cVxYDv2X4fY8/yK/wlWLobHSXbw/zE
         p5Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564517; x=1798169317;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=;
        b=glLUsun4ZkT4X3MVolFhCokNBlSn9U5I1c5cSDBhO+daSRtJ9kvWgGP5ZzEgpvU1as
         tqBemZK7N1QvZLE1jBtABeX6A0me3OL0t7sMP4Yj2HD9xP4HwFnB7k7MlnFf+fQXfzog
         OyRKp8eldl4P6gC0wztr2VHiKyE9VrbRgiLRO/hHOUETOyk+QhmnzFVCoHvSdRO5/9eq
         iNgNl+M4YtZl72Obq3jLv2rIsdGq0JdyyQmm3dbsFJApyCT35ScspXDASlDvB7AgjoKN
         EglhRYZEl3tTwbNd+xtWfusgju5ePL+4ttKZpoc34TnbiGGm3IusUjqTrk6bKDLl9yv9
         0f8w==
X-Forwarded-Encrypted: i=1; AL+hErH0c7QZgVLhw4bNMYN+9t0auO0yYvB/bzFQkGlafqxhLrizlEG2eyd7z10k+qas/6oO1I9PKSK1kNHTuQ/g@vger.kernel.org
X-Gm-Message-State: AB4q+uH5vw9Q8qqllxhJNymiJc2nbrhI6PEZu/nzzTFO4wLzhuld1cIf
	oK8KcLU9a/icP5n3pgMOdEZ8BcbJjorW0okxbipkhYF/OlUb4mRJIf4s3bA6FPrFp0iglAjH4Rl
	gvtZ+SMpVtyWbJZfaSejWOmwNPZ9MNpTsZ7M73c01DmFFucPdXTSD+SQ0YvRfUWfbqYLJGada8b
	Gz1mCluz7XM4pUKYwT4qkLkAuBOeqsaubTGn4qIkx9zBU=
X-Gm-Gg: AZFdTZd+RdPjfgqve9i6Sb8MXtLc26iADTJjgGot1dL+0uohAxAGF0gYxrJB6FkUrPr
	/+5Z7nilnXJN9Ezog54IS7jVHf8vkdCbInGkgWlELUv6Y2XMvzkCP5TXRwQmF22v25M67ja0Pr0
	qScQH1dpifQIVlptdXUzvaSjSWt27hIvyiYlwZbOCDOQgvXReJzJ0qqRwOn1wd0iuPTlsP
X-Received: by 2002:a17:902:cec3:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f56b6c1163mr7039275ad.65.1797564516999;
        Thu, 17 Dec 2026 19:28:36 -0800 (PST)
X-Received: by 2002:a17:902:cec3:b0:2f5:63ca:fd98 with SMTP id
 d9443c01a7336-2f56b6c1163mr7038945ad.65.1797564516483; Thu, 17 Dec 2026
 19:28:36 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214044029.39567-1-zhangfei.gao@oss.qualcomm.com> <04d2e8f2-abc5-49c2-a4ce-47c4fb9b4970@bootlin.com>
In-Reply-To: <04d2e8f2-abc5-49c2-a4ce-47c4fb9b4970@bootlin.com>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:28:24 +0800
X-Gm-Features: Aa3M54qRdl12eNgXOxL5J1Z7ejgUl9lzxIAsdwks4idzmqnx-ym3D2xxhwUsiRo
Message-ID: <CAFkd8hu-UBsd_+rF06eTKhr3R9uiGrvW4LLdBf1kOnSqzARNVA@mail.gmail.com>
Subject: Re: [PATCH] net: pcs: xpcs: wait for USXGMII rate adapter reset
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
        linux@armlinux.org.uk, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, Jose.Abreu@synopsys.com,
        shengchao.guo@oss.qualcomm.com, bartosz.golaszewski@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX9vedHUhPTvCL
 iRWxaz3diQ9hFolVFCxB4qgyhbf4QPhnz+ZfyxoOqgWy31gNfNMxSnobtAr8E1Hs9sForm7r+Qt
 S9FqAYtdWuO5mqV1TgGWgP/MBKld3GG/EPhqV3IDcGSpaFKn1x52X5lz6xjSJua4qu50WZjoQvp
 Aoi9048OSHAAdNUqSr0zPOxTPtyH9/SrP2xc4pINOzwrK4wWVddxu9RMUa71ihMyi6XVNd7bZj4
 BsptiBkh48/Rge83+9lzIIbNBTZJO1nB9rKWhyeuStxV0gRPzHlL6GtPXmASqzyJBfniyPDjr96
 XJeknwHqDYMOLRI4qOvAPYpM74tiwzwrYeTcPyEjbD2EBVe5AxnMIMY0jyVXO6v+FS1fSlxvaBp
 4ewjcomALB8xHw/CKp1RONbs0L6PtBkYGssnJUhjZXqEbZT4o1vjHs1231KTKHU3eKYYWKJveEM
 0D0gpnvtEDBnaFl1Zuw==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24a866 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8
 a=8z1sRYE4LW9QL9Y7wfMA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX/5DFqQoarm+w
 /+qJZgDXq6oCujPqBCzJH7z8zJQyJ/dSAr3ImaLA8hj+rCa9WkHsbeEpXK0bjWEI6RFlzH1fh9N
 PeDKeODyyccvbUc2hrSHiW4+K5QD96s=
X-Proofpoint-ORIG-GUID: ssv8Y0Q1Vx7uG8K9pnI_ocpeQUek1NQk
X-Proofpoint-GUID: ssv8Y0Q1Vx7uG8K9pnI_ocpeQUek1NQk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180013

On Thu, Dec 17, 2026 at 10:39=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi,
>
> On 12/14/26 05:40, Zhangfei Gao wrote:
> > xpcs_link_up_usxgmii() sets USRA_RST and returns immediately.  The DWC
> > XPCS databook 3.41a, section 7.6, step 18, requires software to wait fo=
r
> > this bit to self-clear before continuing the USXGMII link-up sequence.
> >
> > Without the wait, the PHY and PCS can report a valid link while the rat=
e
> > adapter data path is not ready.  This was observed with an AQR113C on
> > Qualcomm Nord: the link came up at 100Mbps/full duplex, but the receive
> > counter remained at zero and traffic failed.
> >
> > Poll USRA_RST after setting it and use the existing error path for read
> > errors and timeouts.  Waiting for reset completion restores receive
> > traffic on the affected system.
> >
> > Fixes: fcb26bd2b6cab ("net: phy: Add Synopsys DesignWare XPCS MDIO modu=
le")
> > Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
>
> This looks legit, however you're missing the target tree (net vs net-next=
)
>
> Can you resend accordingly ?
>

Thanks Maxime, have updated in v2.
