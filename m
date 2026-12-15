Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352282;
	b=2xFHrGHEzceAk7AYE4Gcn8Z4G+etM3Amrq1Agl+WiZQprZkRnOQFgpxudFNlb2TXZ+U7
	 gdBQAyayuOSR5fbd/nRG2DWCOdCFX8VFffpg7RIKkOhSOGOgixu8hQ3PN9HZ8b34oJ898
	 OmVVul2tXoBVafIn8k060KG3jGMd7D8U8AaX/UzY7dZxZBoYOsVYrEmSM/2SVVrrmEYXw
	 0ALPY60x+EnQGBsiM4SXzI2QUVZaluZ9zHCpGBYMl0PJcmON2n1DopBPFqQRGyMvoFrz9
	 YMpgJ9P8IOhZn0YNR014CMotZummEW1mOTAE9T3uKEKv2nxUtVgTxO1i8cB5AHDPDzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352282;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3ndGX8KcOvVC/th5IpZ+y8OPFhcmTLz8cJ2YjaKrHB0=;
	b=EH+F470VLFEF2hrZc2A3kTnsq2XDLFQWO50VM2q7D9SrmohazrtmUGdQouurwm3v400p
	 E2UHkU3/Celnlw+0T5xV9CJAbJT16r3eSfakTOEz3GV3qn1fcRbi5C4Zj28o9PsQWaCV3
	 FhnD0oRIyRBydk7ICQiWw/U+6eVqgWmAELQYdPY8zG1PowSusJ8rGyu/AlBg4dXS1MNqH
	 MnvfjL4A2S3RI6UUuHTAu6T0/b/AwvBDHdq0REsy/dde9uEkAcHcyVrq/P4IeW9+r3kLa
	 dvg0UFWqbhkToIR5+h9Ja4ObOTtv8HW4Crw5SFaeUIAfTQsVo6hoZzYc0+ee0I5/4eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ljh8S2b2;
	arc=none smtp.remote-ip=91.218.175.161
Received: from mta0.migadu.com (out-161.mta0.migadu.com [91.218.175.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E154606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E154606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ljh8S2b2
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jLR1pwF1iSMr4UivKh6nYbWAYoyV8HrsFG7yZ0AXVbo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797352279; v=1; x=1797957079;
 b=ljh8S2b25RZOApNDBZ0nQhG4Gm7B0GqhnfyVmUnGTYiNF4affIDweugYbl7vByCSVUkBkdYk
 LJpQUR0HRkuqf+xu/1TKnJeA9sqbDugNglidT+ZET2RZ/yCScLA/pkv5UbK5IalSEAphnxYxlgt
 1i1+fOlYTy/rBbr9ikeaWNME=
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e17b357ba772c721;
	Tue, 15 Dec 2026 16:31:19 +0000
X-Mizu-Trace-ID: e17b357ba772c721
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 16:31:18 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>, Sebastian Reichel <sre@kernel.org>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org,
 Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
 Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
 Guenter Roeck <groeck@chromium.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Matti Vaittinen <mazziesaccount@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
 avaneesh.dwivedi@oss.qualcomm.com,
 Umang Chheda <umang.chheda@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>,
 kernel test robot <lkp@intel.com>, Francesco Valla <francesco@valla.it>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v17_0/6=5D_power?=
 =?US-ASCII?Q?=3A_reset=3A_Introduce_the_Pow?=
 =?US-ASCII?Q?er_State_Change_Reasons_Recording_=28PSCRR=29_framework?=
In-Reply-To: <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com> <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com> <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org> <ax-ygsVKYVAGFGU-@pengutronix.de> <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com> <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
Message-ID: <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 15 December 2026 15:55:31 GMT, Daniel Lezcano
<daniel.lezcano@oss.qualcomm.com> wrote:
>
>
>Le 15/12/2026 à 16:24, Ulf Hansson a écrit :
>> On Mon, Dec 14, 2026 at 10:10 AM Oleksij Rempel
><o.rempel@pengutronix.de> wrote:
>>> 
>>> Hi Greg, Andrew,
>>> 
>>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
>>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
>>>> <faruque.ansari@oss.qualcomm.com> wrote:
>>>>> Hi everyone,
>>>>> 
>>>>> I believe I took into account all the comments and got the different
>>>>> reviewed-by tags from the different maintainers for the changes
>touching
>>>>> the files out of the scope of the 'reset' area. Is it possible to
>consider
>>>>> this series for merging ?
>>>> 
>>>> This series looks sane enough to me. I recommend this for merging too.
>>>> 
>>>> Let's give akpm a try because he does loads of merging.
>>> 
>>> could you please merge the PSCRR series through your tree? I wrote it
>>> originally and asked Faruque to take it over, so neither of us has a
>>> tree for it.
>>> 
>>> The series spans several trees, which is why it has not landed in one.
>> 
>> I was expecting this to be routed via Sebastian's tree, any reasons
>> for not doing that?
>
>The series is posted since Oct 19th, Sebastian is unresponsive to the
>different pings from Nov 2nd and Nov 5th. He must be very busy.
>
>Bradley suggested to ask Andrew to pick the series as the changes touch
>different subsystems.

yeah, but he's seemingly busy too.. hmm..

>
>

--- Thanks!
