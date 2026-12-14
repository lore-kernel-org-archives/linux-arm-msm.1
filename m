Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265316;
	b=WaVZssXTMsGvQ1Dgkt19AXaKaG666Yr0BaTDOt0+QmlBdPQEm7IUnW2MzZDQrwFTyqvg
	 C+eum3B8X3asTKeMDO2H9KGBMMWcRlO2iyYIq8OdiRSlZqR7ThbcvfVf+gB7xluPS03RW
	 MAG5m0Sxafx7Jp1A/kbtxD08d3SOqxWt5excsMz9AXne+PQq/7GYrNGc4chNWb1+UNG4G
	 BeSWmOsHSNQ0pv6Vr2weIsvib1G7Azfgkt4w7u+iq3F6uRpjSe+jpjllybhpBx5feCW/5
	 KHuQXPiFRy8D/CZ9dx1tFUoSAU/BPa36hmPxA92SNCNYKh1iO91pqNVQAp2eRgklNzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
	b=tbUfxy9JpF/7CfUKSZe9E/RTa1PUPxAYha5RvoyF2+GyTayCIS90l6+7JiYCzcZlNwwL
	 6+tsbMn1NrVyMlBRggMUy48pci+GRBvncG8Ja0/ACA0pi/6g9YN9J07PFmPu1VdWFnoDo
	 BHq/aIYMujX/jFbS59eWLFHpymEkMBwhAYNc8+Q8sd1GQGfjnC6EJfBR/LXCXdA1Gvn3C
	 qqZM0WWl2Obl8vEstuG/Db8QILVyi5lHgtmu/6MkASlLGU2oBLPlCphSJO2xLKR/XUdbg
	 bjhTGLttXWswf3Yyxm9ILMEE3YcM2CfgLFAuzrfYxuTOPMci2z91a2X8Um7GMy3eUyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gRCWaEyR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvIrXsyF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353D4606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 353D4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gRCWaEyR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvIrXsyF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB7FG2633768
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:21:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=; b=gRCWaEyRB25tVbs0
	UFvVRQ0o4CbOVl92Oh15iBg3TIXPnenPBTHzPn3AndVfGjLPZ9WQt9Ad+pv4jhg3
	/8oS6Nuf6tGko02NCpDhkjjxLkGr53HauhIbbr5OTjFGquTWox2KmJrnT6ey0yNs
	3Ig5Z3RbdMyo7s8uTqREDv+ykgaiKZMhaO/fy5h+FgEHzLF/sMkrL/uYCRuUpAUA
	RQXZ8+JgfR6XJAWgu/HWDCxmtwAKGrmNS88Ifyeikp9YCE+eLzGbQpUTiD1BPo/v
	ezoTlNd0HM2GOyw+U+cCwy5kiHNFEtGu54N9lYWNs/0T6CTgoocHncPJM+JmHXew
	xcFsSg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9q5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:21:55 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so2682738b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:21:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265314; cv=none;
        d=google.com; s=arc-20260327;
        b=fnxnnSPgov5Ypi1K+hvPMOA0uuScTsTXQcQdf0Oqlr+FtXAhKnwGzRLQKmrnTcQqs2
         DoNXTUqGDmmEnH1D9J7G7chQX0t53EcEZLsncbK2qPw4a2Wy8JBkrHuja0s6RL8sClVX
         G8cduCE89XxUv0axGSM0a8h/OmJS8rvnnDa/O4HzYZqcfTQZFI9eTNAW3VD1I1pzzBqp
         N+LtEURislE07Tj/f47T3OyUGQzWF5zHmdudZMNBZTN0kAomJyGKNM96uS781Er20U4I
         W//WIXRtUfvpB9rDJAaGgKXidgBDMP9Oq3Ho+cKWqz40Ggh4S5o1flZ4Lkjy3+lLuwFy
         28fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
        fh=KdDQVWqyyOBwd3STsay+01Fn2rt4XoDBdqqDfI+xDn8=;
        b=R9is/NvGg4YMERBGFlymvV6uKIFHtiTICDsehvu7zPa9FWpFc4llm59xMTN0LPR5ME
         k2nD3vtSc3bbzowyr5r80pWtwVkBn9W66ICtfhY2LyeDmvKN3KzJ1WNLzBEUEfj+BhuA
         GfiM4GjMhvS/58IbGjlbESPN5N4bYqT3tWGEfm8fYfVjJL29xTKNTy82V2GaIrzQBYkO
         vpnqJPEUKMH5heNJdT5n/IKaDsV8tayCXmn5klsu4YKpypANXFK5dmuWbgKYLx4/+csv
         ghNKnxOzNuXIz8MXePx5zrGh5P4vnij3zOlv5k2WjntTS9VV/gN8H1xR00UIoDA5BgKk
         PRWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265314; x=1797870114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
        b=DvIrXsyF9z7/qf0OwTX920YrTJMYc4T1woZqH0UCJzYN/N2LsGERAiicm0AgkKese8
         witxMpH2YGBB2YV7nEicdjHY9I+aRXlwHJ8V472prfVhImdoQsnxHXzcCe5tbEb4Ngd/
         FT1+qjGEcZ35toy1x46t66Lydq4pIKSUyiU4ZiyGEfjQw8yioIhDu94/5dcLSwnELyfW
         whxAO1o4rBvqIOis3lTHPW+sIEjM1a/1eIYNdXrk6sqUIa9NBkmVj80orgrQtvr3zzZa
         fC13N/+jjXVlCh17bIj6AsNmxmjCSLPmmBGagjdwj83prjmjBjkHszJZWu7I8kBdXXS8
         1vXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265314; x=1797870114;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
        b=rgB2TokATp/ltZRnv9kHPhgJ1i3cJK/03/7kpjBGWKfoW43przzofQE/llSBzgeoH0
         qfxFe+ChQqRaTakpHoxC2d+wKgXNQkV4sDqHmACFsNln/PEJWaPKo5SB0vpFZPS9gw7K
         khuE8wOQ8xDCxsCWjmV0uqAifI0gPTkBfOeM+MuAidJ7jpuZDfxDJXi4mUzfuUf5Hn9t
         BDkqKxy9SD/zH51Pl3VRswQJqKWzXkHZMG4pfDlN5V/XQeEXvl+LN3SB2hmuLmhqZaNJ
         VDg7uRxFXOw2xbEPL8EA7wZCGAij88+WxlvvsKOHvVGoPA/GaFu3XOyjtiYdh2uxgHuN
         1QEQ==
X-Forwarded-Encrypted: i=1; AL+hErHyfHaIGrMJGEl2bxyR6cVFFbIC2Nv7hkQoZ/Mgqi0LxMXlbVuU9WdgoNb3NNoXaTyEbB02IPDJyBu0jYNW@vger.kernel.org
X-Gm-Message-State: AB4q+uHzlswDaR0Jw92CMpTLBja3eRBkHdzKYiGxVddoE4pbp/hxe55U
	d/sNcofZwFLUibupGh1zyy8G2u1p7nqV+bywNeqD9OxgHPVDjizlYUHddO82YdFv1FE5qQiVbkL
	Q/ik84ul7avfhSv6BYgR32vD4GnqtPGD5G1OasTkEWqu1PJYPr97VrD631Vo+ifEzes+9ZnWV4C
	4Lrd+rbuxViR4yL+wcUPa3gvAoz5Y4Yx/wjjZGLXkpwqx5F/HW7VE=
X-Gm-Gg: AZFdTZcnQ8pBGRECEF/EF3f2DZujE5Uy413P5vH+Kx1hMAObi+9Gl+yQalE7XiZAh3C
	QCPIa7ldFpUumTkc3rI40jUFuqKsqqzX1h4v1hyOSMgatHRqiMVPCRZ8qQO519PNOpmR2Tyj4id
	7r3i+0NMlTugnh4Nu4+JxFsZ3mpBqyLIcLw+C2iaWQoK3be3p5x5nVl+EBvDMT+omHu90B
X-Received: by 2002:a17:90b:5348:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b8ea0242f3mr5461968a91.24.1797265313942;
        Mon, 14 Dec 2026 08:21:53 -0800 (PST)
X-Received: by 2002:a17:90b:5348:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3b8ea0242f3mr5461939a91.24.1797265313344; Mon, 14 Dec 2026
 08:21:53 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127163447.238-1-shyckless@gmail.com> <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
 <95c1b75d-cc0a-4c2a-8ebf-f22cfbd0b858@oss.qualcomm.com>
In-Reply-To: <95c1b75d-cc0a-4c2a-8ebf-f22cfbd0b858@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:21:41 +0100
X-Gm-Features: Aa3M54qLK4I-H5YxHGSsKxlO_xwbuNv4_OjadZKIMZhBI4Cu1Ya5M8KfzIG987I
Message-ID: <CAPx+jO-VgPz8KsAVrpFmnFsRe-Q3uRUTwJsWiDhK1Acji+6PCg@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume fails
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Suyuan Wang <shyckless@gmail.com>, ulfh@kernel.org,
        adrian.hunter@intel.com, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX6sZZenyC1z9q
 sC/dYncFagS9fzbRX7PShunQFA58cFmvCgsMOOe8XsUZ1m/dhxqnsuFpq0FCVi7T5bsI90uROWU
 0t+ERGqR23AjCK+Subnn7T51xejOzveY8c186oifxQOVHwS5M71whvVS3JpInLFYOjU/avJZsOm
 UAMHwwrAiFIv08Ly1hdwqV1hHRMYXOlQARLznwLbz8fZV6t1SjsXe6BKo0yQ8VxRitRUEXmP6nX
 aW+h5GCI5mbcV7eN2UwjwIwUXchq6aE9Ic4cXnHfbn2+PnE+MdYnAAQ1985jo1Dvtc9cmJQB5S/
 hRkiLVna5IPakK37yFHPii/lVaiYWj77Hecx2GsRtSq0GjUdcC3M01rOaY9WiRql8pxAtEYLmbf
 WNMhcXY/zuah5wlku+SI4trQrPr2+2LnbfQ6MvUf5AyVDi+38jj6xarcn1ayio1/wg5d2NrFK4v
 KLJ5sUT24+bomXPy/6g==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2017a3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=ODyHzLV1j5T7wX-j1DUA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: CuNXs4KCs8lQw506hEPBrZka0ndRrK9y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXzcxeO188+q3k
 4D94v48uRGGcVWX1Fhf4E38fDrIr9Be+i/x19fyZc+C5PEtT2OQKAbDc3mJgyiKb2UK9SUuz462
 VSh/y8z8FZlCFkmNI+XRerMB6Y+CtpU=
X-Proofpoint-GUID: CuNXs4KCs8lQw506hEPBrZka0ndRrK9y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065

On Mon, Dec 14, 2026 at 4:47=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/14/26 4:16 PM, Ulf Hansson wrote:
> > On Fri, Nov 27, 2026 at 5:35=E2=80=AFPM Suyuan Wang <shyckless@gmail.co=
m> wrote:
> >>
> >> From: Suyuan Wang <stevewong@hust.edu.cn>
> >>
> >> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> >> the SDR DLL config or resuming the ICE fails after the clocks have bee=
n
> >> enabled, the callback returns the error without undoing the clock
> >> enable. On the ICE error path the OPP performance vote also stays in
> >> place.
>
> [...]
>
>
> >> +err_disable_clks:
> >> +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> >> +                                  msm_host->bulk_clks);
> >> +       /* Only drop the performance vote once the clocks are off. */
> >> +       dev_pm_opp_set_opp(dev, NULL);
> >
> > Please use dev_pm_opp_set_rate() to be consistent with
> > sdhci_msm_runtime_suspend().
>
> No, please don't, that API is horrible and should be avoided, as
> set_rate(dev, 0) drops the OPP vote, keeping the clock ticking
> unpowered. Here it wouldn't hurt per se, but I want to get rid
> of it some day..
>

I totally agree, but I favor consistency in these kinds of cases.

That said, I am perfectly fine if there is a preceding patch that
moves away from the set_rate() API.

Kind regards
Uffe
