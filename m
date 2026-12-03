Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304591;
	b=Z0mI3souWQYlU/hqgheilcPBTVW0HG1JEMgyQdhbpJ1eiUTBtdSJAZGU7f2jNcrww5tT
	 p0ryHN2bRBaPlecA8iTysljghcwwTrOUnS5J96D6sTwQrUy7C2rdukrdWpUHY9JYAnA2A
	 s2fKsTGyR+pVaDdm308umXmjsWQ2pWn9lnAlCi9PXQK+TYybqhb7rXPyeYLasiQkC+1zK
	 NI1nfzJqjyycV3NzPz2VBiTMXeQuv4paqbMgJ7IvCR8wiv5GmiYVvwqAuNwpZOVurcJNz
	 sN+BSY95S1k6VIvjrBU/zotFBGC25B5Zr0VYa8q9MQ90zQpkzTgx5Mj+k2EuBx5PvQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
	b=X0UCXg2up1paeqHpU+iaNM3vJWwvf3jCEC9qhv9JnvXmmWiI5fcG0hSHcaebQ8PzrQP0
	 6+2912k7/yK86p42wS7FBAoLATqYNYt1fC/j+SrAKuSPb3Gx+ywHSE13K3rXseau/Wg7d
	 Ef4i4ohSF1zrFSjQH1gyGPp1Qhz/t0UA3W6dz0SiFBX6whd4KvVS4D7DJtw5dL+eVvixT
	 NKjQnro0ocUbD0YdOeAhvc+rt3dfFLpiwFvIjoTKH6SlcvGp1ZvzjSEI9hUgwKXOdxHkG
	 5vu2vgooXK9BL0kstYThpgcwvjMcUUkfgMqWuBGISInTK1KWjxhjsWQglSGqU7ESnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0Cpyu5c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdG0z1Vi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A25606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0Cpyu5c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdG0z1Vi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG5bo3103016
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=; b=D0Cpyu5cYcUd4Xni
	TCjTkbn0/iDIczwwid+GrRoNy8qHS1U0pxjqMyfAh2nErCT8ljO4z16yE2nta37J
	pGEam/zEUkrxb2SSg6OZH4hnKohLbWdeEIfa+ciGat+CAMfcbRrhl0Xyrazt/A7J
	E51Z0Df5bZYBGiu5nIZiNrVU6ulSSMpI+7hmRu0VsyCDP6Ov1PmrBTlFXuNuzUVi
	Ovg7ruEwpNADo3yOu/4787ocWtxE1NLw6PtqDpQL+MbZMeBdsA7u/QCaoQ4Gi0I8
	0a2/IIzx0euooH9rjr6rWjIYqrWXKCjIooJtUcvcwJ2vDsEdF1k5bUXdXVUtpYYP
	F8i9tw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga034-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:29:50 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so21718941cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304589; x=1796909389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=DdG0z1Vi4aamcGFQJ/0I2Poo9V1Lf0Mw3yZ4azVFfwdltdwxhP/qsCgzVLwFxUkKH6
         aPC6a1URfbeTGNbHdxMKKjk/xaf/EhuX6EI4ss/oWrME6iUb2hcsNpUmYg+L9BEsZNq7
         tdCDO99bpnPj46194KSCRIiVGJ1FbH8ELnsjy4mwFgrhoQfjpIlsSft7PrseZxBGkfXl
         9fhguGGGYL2vlniq5OKVgPye9D1HGpUBx8kOoG5iEYdvIVptPeLCm3beedNWlMiha4eE
         sZOXGlTqEr9BShQ8CgmyHk2MNfuxCcx4ZrBSgen6co9XG160+0Kn0fWeGDgvqqdltG8R
         gaZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304589; x=1796909389;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=H2oLJNjXGSUmyDp7FsVagnDWLRnNZFsOijJLhzm6ziuW1/OO1JGnnWtzKnUETX8KY8
         Zsx0gF/EgOrwyGg4SkeUtdFO3bKHZKti3XFNU1bsg+yt4pnBiihN9cUfgZat3bqd7ftJ
         Znyj3tKhxr+7eq1e9j1J+lxSi6STctnv1pg4ntdV1nNTgtrRIDdjRrGApcIovi96z+cS
         VUUiGvKF6M5WJ985Y5lFdsPHfp9W92rLkty89QkMWRNvzIM/mbuRAB4rpqGcN+91kK5G
         ab4baBuj/Cc3c90Yai3QyvEe/V5QRU+vW8rNagCYjvJGruGJNyD/zCbmkrf9hjuDvJml
         WfVw==
X-Forwarded-Encrypted: i=1; AL+hErE1l099AHO3GcxQuTh/x6E6Bk8al22SsD6n0UV4zNXFLbBZdiAeFMSVNfan4y+VJXKKxTizc+uhuJ95ByJo@vger.kernel.org
X-Gm-Message-State: APuU4Z8QIUbPoW8FQjQmu72h2mb+fP8G56KY0W64KGWGZ0KdVv8InC+n
	1z3qTxrhR+s/wTaR3d/8T5y53gIb5xBeClpuVAbiyD/38qcn7FLHG5o0wdtI+d1njXeRfiYC/Ni
	iLm4zcplSCBoq+gHtYKP4EhSiHniiiZLq20ugoB1SP/RfENRgO/VoPJXn2ZiaiJf3Lp2a
X-Gm-Gg: AZFdTZcqoxvLnlzjv+hHut3F0N5C+nvCS4lPBqA6We43p7bXqrM6H0CT5FKUYhP/jrF
	/Bij4BFkMXJw8U583L4sxehH31fxJsTEGhiOIcEDbwakaVgMMyypxOdxDe9r/FcjbWJ2lxbPf3x
	KoRQXXCfs/CQCSzOOd9TbWVfgNIPVC2KQeNPjtRQ1gE9GWFR5RHaoiP6Lce/FOeiYFg57IeBevL
	O/3lFx0CgYz+xIa+o16EidZHsB/Dzt89tHCAZcNGiu9ylNJ2nhX1RmyoLTjP5CbujwpAvCrmwAL
	S9Nzkz1hwabkbN3zBuYJzycDcFVkm1V/eAM3GPiq+4grrUcVA6DSiRr6fD4SmUMKhmSJQbbP0ud
	KMpwINlqfuQPGAIi/FtGSKxESPAq7r4stBW1y/vkseLnLGBfhO8WsfGVD9zTd7bQvP9gnCw==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981911cf.3.1796304589406;
        Thu, 03 Dec 2026 05:29:49 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981191cf.3.1796304588852;
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1468977466b.29.2026.12.03.05.29.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Message-ID: <a58a2278-c682-45cd-93ab-af2b970d7b8c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:44 +0100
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
Subject: Re: [PATCH v27 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 83dG0sOvBhfjO5KemdWod5LZ46Mz8YYI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXzFd2ziPXr6bR
 lrjgy0HjLcevJBy0o3Vivz8knAxQC74d+m+Ew7SyWElrL9xcFlOUsP37bCWzdiRECv3RHZYtFMX
 JmcGfBV+ISxYCbr+BHoElpkqwDX39eg8+CJi/k57uVLtVsmgVM/Tc+XkTY7c1v1ZfbapXYQ2Fle
 rE6IIytyGzCfzNHVN7M8h7Y+pVXdCcCqnUlVslo6JOyDS4P/FqVefuFnegzHDDi0yHNLbxENuBg
 SZ+LD0L/9vmhwr+4z4CIPmG0vqvOMZq2UyziG479BMbmjjbEoq3ehbcaw2akEMprHVp7mpB5Nx/
 ykfNOV3V6+w5RMhaeUzPaTrQYe2IDO8iV8omfd+XpMZJu8uMLONbUZFcmqeHYwNQwoloXoVCGG9
 JLfqRW+s2Ct1arIjApWXpoBc2H5a/L8m+LKqv5JEYcYBFOsBZrcwFfSkQ+s1ufhskWWWgDm8UHl
 aiRHF6GXNjscXyUoojA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX4WXvjqbkN14Q
 SgL78DeljGBe4K4w/kDJ0JXPx7EwYIn2PvFr5jFYhoW5fsjGaifr4UCRy37PM9196jTe+j0hFau
 TCMRKXxuEocv4PaHTHBi+Lw/ccZz1JU=
X-Proofpoint-GUID: 83dG0sOvBhfjO5KemdWod5LZ46Mz8YYI
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b116ece cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
