Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037199;
	b=nxK6WUVARlqLvoRv2CZU6PfoCVpilx7oPkdkTZbEPnC0l6fdUzAlAZ/4rTiw8v7jUcfk
	 chm1OGkkQJwaQV2BDX5IbWmnokfdTREPCdWD2FuhvSybWQohERbm0GtfTf2RtBek0JWyf
	 32XgDwBe1Ek3wi7fMJCkQ8bXZDwF3qg4Z3dXwjOWrhoCnCh7OwljQbg71YftmeVt45fzh
	 Er6PjdxFXylv+ktOfqMpEze74Yat5iz6qRRmgEv8RAJiFOneTuKvEkCEl0l6SsUYr0u4E
	 5T+8een5IQfnKL0UEbQAR7/X9JHAolt+K7fYH1cfTjlEL2265q2tEGWb6pzS8m2o3LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
	b=q+2h9PoA8Ny2qdYpUqXYhgx63Q9yqoFiWo/0yHlaBQZytZue/7phmQkY2HT1IPWAJWym
	 7mxy4/7eTdyq2VAAqMTNbK6CyrRE86At0EtDj4/uHP727hak7mZ7dqHhlKP5DcjjLgb2f
	 Fn4ueTp62c0dELOa1xWgVOAjSfuf8c61vi/14vim1AeO9aDXqjIXasHJz0nuoCSWS5MaX
	 W2pRl28cB+l5vCBuXhd7LQIXrFptHMe0wY4nIF/prPkfcSUisxQk21VYCh8NK+pLFn+Fh
	 e6nKOfKFWf1peGahR2SR6tUajqnaa4SfH/ExuOaxoL0KSwvC0FhK7TjWD2NGbBhHDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIHWKlHS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fz0x6Ynl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58403606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58403606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIHWKlHS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fz0x6Ynl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V1rt2004107
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:13:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=; b=gIHWKlHSFc4DjnPA
	/Ya+yvD3E6++B/yrSWZuB273YlTiMGvkq/0RCp8jwEAfLrWQvnjFFOoIRjkUEqkl
	k51Djk6oQWKZBeE4xdcwrK2VPBZsxWycuauUj7AfInDKSqU4ScaP5Cwlqmv1u1+7
	cDcNdcN/dWW8cp8aCgz6XSq8oelYoSr/+7rwFyornjAKYsm1+WiQVKw8Zx19+yzy
	f9fZWtfnbLuyl3z7CqsfdV4TZkjyr47JLcyrpeZcAP8TEmjvTwl2aht+r/M7d0Gn
	yLjN7eHdlVoRW/zHGCL1B8Y1mF6Rmzf3/yAyjnoCfRyPtxuTB2CC2K5T/lLQSK4r
	Nud5DQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h1p1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:13:18 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so23143131cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037197; x=1796641997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
        b=fz0x6YnlT1aZw9zpgN3x4Pr6BrM1nxQHVmFxyGEUpVgONsmeUsx71fwQcrCOV3P3QX
         R5PPEFniUmixoWUnZbHdy/WJEz5t1Z9/hlb73MY2703acMCblvbnm8clB+HJ9UUGBYRO
         EfYqZuw6YDa4xzDHdrhuvwEY87c8eaC73LJv5D5GHA7NDOFDgAt0nE/dr5+XZ4yk7+cr
         u/t7Vbx8HiX7kL8GfrU01VlPFmUry8YoTyYYSTVTYbngb4kk2ry4GIR57ZGQ2oOdFtKT
         U/RTZYZOIVOVOLYRnqqzG8teixJMYyc4CXH4hlHysCp3tNU0BlKR9MagXeLEY2ibpE2T
         PLXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037197; x=1796641997;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
        b=C7nXeZNKu3+JYCoXXqc35OIe8E5SCrEEJuAQOf8f4ZnVEYTmU9qMzxRAmwBvKY0Wlr
         RTbR73LGN32Fotx+iqCQiI0M/+BXjSwoXs/Yyf//06Iy2cA4ATWTcNb60zRUYhH1/Dbx
         RPiTww54ArEDT4rhZl+Aw9HNTDRhnqBcowtO+z4BwkSY94rWVOCPOjVogQQqO8Q0qwk4
         yCgwGV9HHftdeEeGsP6xU4fhYuH8YsALLU7Tu+Qq2os8cXsLPtIG8P6XqUwb1Lq5ngwr
         wAIygE4Sg/4rxabeNZvLN2Fa6rTI5o8+jtwl0YRfGUTkoBjwklNqTKVpr9e1QKupvbsD
         f2mQ==
X-Forwarded-Encrypted: i=1; AL+hErGRlBXdfgdSTp89W+Tv09hujJiOQcK+wAsmgGW7PCzgdeiB7h39gozJh8iCoL97NY0jg0tETnzCqdFbvVTt@vger.kernel.org
X-Gm-Message-State: APuU4Z86NqA20WF0vAyVcx/eiSiU0EWO4rJCxmE6v7nMWSh0XfxzZgdK
	VcPCXhvj6XwQ8B7zPr8M20CbXcglNukbY8X7HnzwM9DOuZWaeLxAS2KcQUnCiXCJ4mJMIv5YmxU
	Qz3T/nDlRshj62FasYAiicBdggMAO6Toc5P1N7cRRVVoFckoApeUJPhpejJS5HTJlpcj4
X-Gm-Gg: AZFdTZeNsWd9/R0+vAkKqm23cIvP1xkK2dVBGYBrgZ8KYc2WwxF3ZU0jBHe9grnnGsD
	GdG35LUfmPZnm41h5mK7gdjhu7/i6Sez01Bs9eF2r3hL5cDEn/tPuRMfAsF0Tivrke1mthpusfF
	N3SXpjp0bGm84bdABijY6kwJjcywDKXik5dCXG0xpJlZdOgM8Pd/vZP6t7TYPy/5ZqZ2SynWsAz
	uTuoWeWRkr/vVsarZ+3C/MaDCA4juuClaNrxNtAqPZEEjECNQHDzhe00j8039mqXMcgtLGKd78C
	Yw+ES8dyx/1B14MSM9GUnISTga+rCvs381Gt7g/+e1wHE7/HnX74oriIX009etTm19sIMcDVzR0
	qg2/svZ2kSPtxmWdp1GKalDwqgPyFq/i/8pg2RoSIe1yyhxulSv+G3VeLpwVdUrnoCiD/Cj4=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5567797485a.0.1796037197594;
        Mon, 30 Nov 2026 03:13:17 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5567791785a.0.1796037196973;
        Mon, 30 Nov 2026 03:13:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm1116015866b.50.2026.11.30.03.13.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:13:16 -0800 (PST)
Message-ID: <c3acd30f-8b9c-4145-aa27-6c65f02751f8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:13:13 +0100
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
Subject: Re: [PATCH] drm/msm/a6xx: fix error unwind in a6xx_gmu_wrapper_init()
To: Elkin Cruz <elkin@google.com>, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, irogers@google.com
References: <20261120192446.2874087-1-elkin@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120192446.2874087-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Bf4WvQAdlPdBsKY8r7D5M72Sh_J85TpW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX0uUgF4Fgc8iU
 OmYDuXgWPfGjXBKQKYCC/NZEd2tIyXktOUZXuPXDKJan7b8NbZx+gmzOFfpHQwN7WbuUIGOREzK
 dSi2hO8TQyjKCJFoplx3Jzu+SsvyGBc=
X-Proofpoint-GUID: Bf4WvQAdlPdBsKY8r7D5M72Sh_J85TpW
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d5a4e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=WsYem2OSDvz5zNrDN4YA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX1WkD+Uz+t/DP
 PIrNV1SvMyqrXfy9CGSxVXVQJdNqg8FmHX+VhT/EMzlV6nIfvzazyrUGvh9FxSOV+NIqLhV+gL1
 ZQcvemptokjj92Xl2Ds2paV/WFSvQJtielPaaFqZwUwvsbOymBYG2LiKz0Cl7tln24lhtVBc1PG
 ekfuSINjPj8pvmu25+hZeP6Pzqhkf6A3fK/QUCARbkGC618q6l91wM/L7TjQG/rKiTyee+yv/t6
 +DDzwEqxbzEXdpp8jz/yuBVDgg5qMa+cdrzfMe1VwvPYnxj1wBR6qU8+hrFE57t2JMvllTzMgFp
 P7TrIhO6SXW0fcNEB5OG1RYcdXrSgN0eCLdpvW8eW9ZQ7Nl4lWo+DO/L7smVgxZadN/GCQszK5L
 sf0Qk3GKigbqmHhc22VVs7skZKUen02F//bMn6j4CTrha1xAGt8tImFI3AWoZ5Lfjn7hQp2q107
 ZUXNisF1Cp86UbVglhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/20/26 8:24 PM, Elkin Cruz wrote:
> a6xx_gmu_wrapper_init() has three error-unwind bugs when initialization
> fails before gmu->initialized = true:
> 1) When a6xx_gmu_get_mmio() returns an ERR_PTR, goto err_mmio passes
> the error pointer directly to iounmap(gmu->mmio). Jump to err_clk
> instead.
> 2) When dev_pm_domain_attach_by_name(gmu->dev, "gx") returns an ERR_PTR
> (such as -EPROBE_DEFER), goto err_mmio skips detach_cxpd, leaking the
> attached gmu->cxpd domain and its runtime PM device link. Jump to
> detach_cxpd instead.
> 3) err_clk: drops the gmu->dev reference without calling
> pm_runtime_disable(gmu->dev) to balance pm_runtime_enable(gmu->dev),
> causing an unbalanced pm_runtime_enable() warning on the surviving
> GMU platform device across -EPROBE_DEFER retries. Call
> pm_runtime_disable(gmu->dev) at err_clk: before put_device(gmu->dev).
> 
> Fixes: 5a903a44a984 ("drm/msm/a6xx: Introduce GMU wrapper support")
> Fixes: 15cc59ac954e ("drm/msm/a6xx: Add support for Adreno 612")
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
